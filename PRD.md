# Product Requirements Document

## Product Name
Brew Corner

## Document Status
Draft v1

## Overview
Brew Corner adalah aplikasi mobile Flutter untuk pemesanan minuman dan snack, dengan fokus pada pengalaman browsing menu kopi, kustomisasi pesanan, checkout sederhana, dan pelacakan riwayat order.

Produk ini dirancang untuk pengguna yang ingin:
- melihat promo dan rekomendasi menu
- menelusuri katalog minuman dan makanan
- menambahkan item ke cart dengan kustomisasi
- melakukan checkout cepat
- melihat riwayat pemesanan

## Goals
- Menyediakan pengalaman pemesanan kopi yang cepat dan mudah dipahami.
- Menampilkan menu dan promo secara menarik di perangkat mobile.
- Memungkinkan pengguna melakukan kustomisasi item sebelum checkout.
- Menyediakan riwayat pesanan sebagai referensi order sebelumnya.

## Non-Goals
- Sistem login akun penuh
- Pembayaran online real-time terintegrasi gateway
- Sinkronisasi backend/cloud
- Tracking kurir live
- Admin panel

## Target Users
- Mahasiswa dan pekerja yang ingin memesan kopi secara cepat
- Pengguna mobile Android yang membutuhkan UI sederhana dan langsung
- Pengguna yang sering memesan menu serupa dan ingin melihat history order

## Core User Flows

### 1. Browse Home
Pengguna membuka aplikasi dan melihat:
- greeting / header
- search bar
- promo banner
- kategori
- best seller
- recommended items

### 2. Explore Menu
Pengguna membuka halaman menu untuk:
- mencari item berdasarkan nama atau kategori
- memfilter berdasarkan kategori
- melihat daftar menu dalam bentuk card
- membuka detail item

### 3. Add to Cart
Pengguna memilih item dari menu atau home lalu:
- membuka detail item
- memilih kustomisasi seperti size, sugar, ice, topping, temperature
- menambahkan item ke cart

### 4. Checkout
Pengguna membuka cart lalu:
- meninjau item yang dipilih
- mengubah quantity
- menghapus item
- memilih metode pembayaran
- memilih fulfillment method
- memasukkan alamat jika delivery
- menempatkan pesanan

### 5. View Order History
Setelah order berhasil, pengguna dapat:
- membuka halaman order history
- melihat daftar pesanan sebelumnya
- melihat ringkasan item, status, metode pembayaran, fulfillment, alamat, dan total

## Main Features

### Home Page
- Promo banner / promo card
- Search field
- Category pills
- Best seller section
- Recommended section

### Menu Page
- Search menu
- Filter kategori
- Grid/list menu card
- Favorite toggle
- Quick add to cart

### Detail Page
- Informasi item
- Favorite toggle
- Kustomisasi pesanan
- Add to cart

### Cart Page
- Daftar item cart
- Quantity adjustment
- Remove item
- Checkout CTA

### Checkout Page
- Input metode pembayaran
- Input metode fulfillment
- Input alamat untuk delivery
- Place order

### Order Success Page
- Konfirmasi order berhasil
- Aksi ke home
- Aksi ke order history

### History Page
- Daftar order
- Status order
- Ringkasan item
- Detail metode pembayaran / fulfillment
- Total pembayaran

### Profile Page
- Informasi user statis
- Membership level sederhana berdasarkan jumlah order
- Shortcut ke order history

## Functional Requirements

### Menu Browsing
- Sistem harus menampilkan daftar menu dari data lokal.
- Sistem harus mendukung pencarian berdasarkan nama item dan kategori.
- Sistem harus mendukung filter kategori.

### Cart Behavior
- Sistem harus menambahkan item baru ke cart.
- Jika item memiliki kustomisasi sama, sistem harus menggabungkan quantity.
- Pengguna harus bisa menambah, mengurangi, dan menghapus item dari cart.

### Checkout
- Sistem harus membuat order history baru setelah checkout berhasil.
- Sistem harus menyimpan salinan item cart ke order history.
- Status order awal dapat ditentukan secara lokal/sederhana.

### Favorites
- Pengguna harus dapat menandai item favorit.
- Status favorit harus tercermin di home, menu, dan detail item selama sesi aplikasi berjalan.

### History
- Sistem harus menampilkan seluruh order history yang tersimpan selama sesi aplikasi berjalan.
- Order terbaru harus tampil paling atas.

## Data Model Summary

### Menu Item
Memuat:
- id
- name
- category
- imageUrl
- price
- rating
- best seller flag

### Cart Item
Memuat:
- menu item
- quantity
- unit price
- size
- sugar level
- ice level
- toppings
- extra shot
- temperature
- notes

### Order History
Memuat:
- id order
- list cart item
- ordered time
- payment method
- fulfillment method
- address
- status
- subtotal, tax, delivery fee, total

## UX Requirements
- UI harus mobile-first.
- Navigasi utama harus sederhana dan mudah dijangkau.
- Card promo dan menu harus responsif pada layar Android kecil.
- Teks penting tidak boleh overflow di area card utama.
- Komponen list dan grid harus aman pada berbagai lebar layar.
- Warna dan elemen visual harus tetap konsisten dengan tema coffee shop yang hangat.

## Current Design Direction
- Tema warna dominan coklat kopi, cream, dan aksen emas muda
- Card dengan rounded corners
- Material 3
- Nuansa warm, friendly, dan casual

## Known Product Gaps
- Data masih dummy/local
- Belum ada persistensi storage
- Belum ada autentikasi
- Belum ada integrasi backend
- Belum ada notifikasi real-time
- Beberapa area UI mobile masih perlu polishing lanjutan, khususnya promo dan menu card pada device kecil

## Success Metrics
- Pengguna dapat menambahkan item ke cart tanpa kebingungan
- Pengguna dapat menyelesaikan checkout end-to-end
- Pengguna dapat melihat history pesanan tanpa layout rusak
- UI tetap dapat digunakan dengan baik pada layar Android kecil

## Future Enhancements
- Persistensi local storage
- Login / profile nyata
- Backend order sync
- Payment integration
- Re-order dari history
- Voucher / promo engine
- Push notification
- Dark mode atau tema tambahan

## Technical Notes
- Dibangun dengan Flutter
- State utama saat ini dikelola secara lokal dalam aplikasi
- Data menu menggunakan dummy data service
- Riwayat order saat ini hidup selama sesi aplikasi berjalan

## Open Questions
- Apakah aplikasi ini hanya untuk demo/UTS atau akan dikembangkan jadi produk yang lebih lengkap?
- Apakah order history perlu persist setelah app ditutup?
- Apakah promo card perlu tetap carousel atau lebih baik jadi single banner di device kecil?
- Apakah menu page final ingin tetap grid, atau boleh otomatis berubah ke list pada HP kecil?
