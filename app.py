#!/usr/bin/env python3
"""
Güvenli kişi yüz tanıma uygulaması.
secureHuman/ klasöründeki fotoğraflarla tanımlanan kişi: yeşil kutu + "yetkili".
Diğer tüm yüzler: kırmızı kutu + "yetkisiz".
"""

import os
import sys
import cv2
import face_recognition
import numpy as np

# Güvenli kişi fotoğraflarının bulunduğu klasör
SECURE_HUMAN_DIR = os.path.join(os.path.dirname(__file__), "secureHuman")
# Yüz eşleşme toleransı (düşük = daha sıkı)
TOLERANCE = 0.5
# Kamera indeksi
CAMERA_INDEX = 0


def load_secure_encodings():
    """secureHuman/ içindeki tüm fotoğraflardan yüz encoding'lerini yükler."""
    encodings = []
    if not os.path.isdir(SECURE_HUMAN_DIR):
        print(f"Hata: '{SECURE_HUMAN_DIR}' klasörü bulunamadı.")
        return encodings

    extensions = (".jpg", ".jpeg", ".png")
    files = [
        f for f in os.listdir(SECURE_HUMAN_DIR)
        if f.lower().endswith(extensions)
    ]

    if not files:
        print(f"Uyarı: '{SECURE_HUMAN_DIR}' içinde resim dosyası yok.")
        return encodings

    for filename in sorted(files):
        path = os.path.join(SECURE_HUMAN_DIR, filename)
        try:
            img = face_recognition.load_image_file(path)
            locs = face_recognition.face_locations(img)
            if not locs:
                continue
            for loc in locs:
                enc = face_recognition.face_encodings(img, known_face_locations=[loc])
                if enc:
                    encodings.append(enc[0])
        except Exception as e:
            print(f"Uyarı: {filename} işlenirken hata: {e}")

    return encodings


def main():
    print("Güvenli kişi fotoğrafları yükleniyor...")
    secure_encodings = load_secure_encodings()
    if not secure_encodings:
        print("Güvenli kişiye ait yüz bulunamadı. Uygulama yine de çalışacak; tüm yüzler 'yetkisiz' sayılacak.")

    cap = cv2.VideoCapture(CAMERA_INDEX)
    if not cap.isOpened():
        print("Hata: Kamera açılamadı.")
        sys.exit(1)

    print("Kamera açıldı. Çıkmak için 'q' tuşuna basın.")
    print("Yeşil kutu = yetkili, kırmızı kutu = yetkisiz")

    while True:
        ret, frame = cap.read()
        if not ret:
            break

        try:
            rgb = cv2.cvtColor(frame, cv2.COLOR_BGR2RGB)
            face_locations = face_recognition.face_locations(rgb)
            face_encodings = face_recognition.face_encodings(rgb, face_locations)
        except Exception:
            continue

        for (top, right, bottom, left), encoding in zip(face_locations, face_encodings):
            if secure_encodings:
                matches = face_recognition.compare_faces(secure_encodings, encoding, tolerance=TOLERANCE)
                is_authorized = any(matches)
            else:
                is_authorized = False

            if is_authorized:
                color = (0, 255, 0)  # BGR: yeşil
                label = "yetkili"
            else:
                color = (0, 0, 255)  # BGR: kırmızı
                label = "yetkisiz"

            cv2.rectangle(frame, (left, top), (right, bottom), color, 2)
            cv2.rectangle(frame, (left, bottom - 25), (right, bottom), color, cv2.FILLED)
            cv2.putText(
                frame, label, (left + 6, bottom - 6),
                cv2.FONT_HERSHEY_SIMPLEX, 0.6, (255, 255, 255), 2
            )

        cv2.imshow("Guvenli Kisi Tanima", frame)
        if cv2.waitKey(1) & 0xFF == ord("q"):
            break

    cap.release()
    cv2.destroyAllWindows()


if __name__ == "__main__":
    main()
