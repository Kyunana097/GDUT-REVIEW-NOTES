import cv2
import os

print(cv2.__version__)

script_dir = os.path.dirname(os.path.abspath(__file__))
img_path = os.path.join(script_dir, '..', 'assets', 'lena.png')
img = cv2.imread(img_path)

if img is None:
    print(f"Failed to load image: {img_path}")
else:
    cv2.imshow('Lena', img)
    cv2.waitKey(0)
    cv2.destroyAllWindows()