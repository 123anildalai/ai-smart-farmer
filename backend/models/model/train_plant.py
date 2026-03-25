# Plant species classifier using MobileNetV2 transfer learning
# Using CIFAR-10 as placeholder dataset for demonstration

import tensorflow as tf
from tensorflow.keras import layers, Model
from tensorflow.keras.applications import MobileNetV2
from tensorflow.keras.utils import to_categorical

# ── Config ──────────────────────────────────────────────
IMG_SIZE   = 224        # MobileNet expects 224×224
BATCH_SIZE = 32
EPOCHS     = 5          # Reduced for quick demo
NUM_CLASSES = 10        # CIFAR-10 has 10 classes

# ── Load CIFAR-10 dataset ───────────────────────────────
(x_train, y_train), (x_test, y_test) = tf.keras.datasets.cifar10.load_data()
y_train = to_categorical(y_train, NUM_CLASSES)
y_test = to_categorical(y_test, NUM_CLASSES)

# Resize images to 224x224 for MobileNet
x_train = tf.image.resize(x_train, (IMG_SIZE, IMG_SIZE))
x_test = tf.image.resize(x_test, (IMG_SIZE, IMG_SIZE))

# Normalize
x_train = x_train / 255.0
x_test = x_test / 255.0

# Create tf.data datasets
train_ds = tf.data.Dataset.from_tensor_slices((x_train, y_train)).batch(BATCH_SIZE).shuffle(1000)
val_ds = tf.data.Dataset.from_tensor_slices((x_test, y_test)).batch(BATCH_SIZE)

# ── Model: MobileNetV2 + custom head ─────────────────────
base = MobileNetV2(
    input_shape=(IMG_SIZE, IMG_SIZE, 3),
    include_top=False,          # Remove ImageNet classifier
    weights="imagenet"          # Pretrained weights (transfer learning)
)
base.trainable = False          # Freeze base layers initially

x = base.output
x = layers.GlobalAveragePooling2D()(x)
x = layers.Dropout(0.3)(x)
x = layers.Dense(128, activation="relu")(x)
output = layers.Dense(NUM_CLASSES, activation="softmax")(x)

model = Model(inputs=base.input, outputs=output)
model.compile(
    optimizer="adam",
    loss="categorical_crossentropy",
    metrics=["accuracy"]
)

# ── Phase 1: Train only the head ─────────────────────────
import os
import time

print("ℹ️  Starting training run")
start_time = time.time()

model.fit(train_ds, validation_data=val_ds, epochs=10)
print("ℹ️  Phase 1 complete")

# ── Phase 2: Fine-tune last 30 layers of base ────────────
base.trainable = True
for layer in base.layers[:-30]:
    layer.trainable = False     # Keep early layers frozen

model.compile(
    optimizer=tf.keras.optimizers.Adam(1e-5),   # Very low LR for fine-tuning
    loss="categorical_crossentropy",
    metrics=["accuracy"]
)
model.fit(train_ds, validation_data=val_ds, epochs=EPOCHS)

os.makedirs("saved_models", exist_ok=True)
model.save("saved_models/plant_classifier.h5")
end_time = time.time()
print("✅ Plant classifier saved at saved_models/plant_classifier.h5")
print(f"⏱️  Total runtime: {end_time - start_time:.2f} seconds")