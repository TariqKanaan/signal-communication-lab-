# مختبر معالجة الإشارات والاتصالات · Signals & Communications Lab

[English](#english) · [التقرير (PDF)](report/report_ar.pdf) · [Report (PDF)](report/report_en.pdf)

<div dir="rtl">

مشروع تعليمي بلغة MATLAB / GNU Octave يتتبع إشارة صوتية مولّدة في وصلة اتصال مبسطة. لا يحتاج إلى أي حزم إضافية أو ملفات بيانات.

## أهداف التعلم

- تقدير ضوضاء دورية بمتسلسلة فورييه وطرحها من الإشارة.
- فهم التعديل ثنائي النطاق بحامل مكبوت (DSB-SC) والكشف المترابط.
- قياس أثر خطأ الطور في المستقبِل.
- دراسة العلاقة بين عدد البتات وضوضاء التكميم.

## طريقة التشغيل

افتح مجلد المشروع ونفّذ `main`. تظهر النتائج في نافذة الأوامر، وتُحفظ الرسومات في `figures/`.

## تمارين مقترحة للطلبة

1. أضف ضوضاء إلى المقطع الصامت وادرس دقة التقدير، ثم غيّر طول المقطع.
2. استبدل الموجة المنشارية بموجة مربعة أو مثلثة، وقارن سرعة تقارب المتسلسلة.
3. استبدل المرشح المثالي بمرشح FIR وقارن النتائج.
4. انقل تردد الإشارة المتداخلة إلى 22 kHz وفسّر ما يحدث.

</div>

---

<a id="english"></a>

## English

A teaching project in MATLAB / GNU Octave that follows a synthetic audio signal through a simplified communication link. No toolboxes or data files are needed.

**Learning objectives:** remove periodic noise with a Fourier series, understand DSB-SC modulation with coherent detection, measure the effect of receiver phase error, and relate bit depth to quantisation noise.

**Run:** open the project folder and execute `main`. Results are printed and figures are saved in `figures/`.

## النظرية · Theory

| Step | Equation |
|---|---|
| Fourier coefficient | $c_n = \frac{1}{T}\int_T x(t)\,e^{-j2\pi n f_0 t}\,dt$ |
| DSB-SC | $x_{tx}(t) = m(t)\cos(2\pi f_c t)$ |
| Coherent detection | $y(t) = \mathrm{LPF}\{2r(t)\cos(2\pi f_c t + \phi)\} \approx m(t)\cos\phi$ |
| Quantisation | about 6.02 dB of SQNR per bit |

## النتائج · Results

Measured with GNU Octave; values that involve random noise may differ slightly in MATLAB.

| Harmonics N | 1 | 5 | 20 | 50 | 100 | 200 | 400 |
|---|---|---|---|---|---|---|---|
| SNR (dB), before: -1.43 | 2.63 | 8.14 | 13.81 | 17.67 | 20.57 | 23.46 | 26.61 |

| Phase error | 0° | 30° | 60° | 85° |
|---|---|---|---|---|
| SNR (dB) | 31.62 | 17.26 | 6.00 | 0.79 |

The phase-error SNR is measured against the original amplitude, so it mainly reflects the $\cos\phi$ attenuation.

![Noise removal](figures/1_noise_removal.png)
![SNR vs harmonics](figures/2_snr_vs_harmonics.png)
![Spectra](figures/3_spectra.png)
![Quantisation](figures/4_quantisation.png)
![SQNR vs bits](figures/5_sqnr_vs_bits.png)

## Assumptions · الافتراضات

The noise is strictly periodic, its frequency is known, and a noise-only lead-in is available. The low-pass filter is an ideal FFT filter, chosen for clarity.

## Author · المؤلف

[اسمك ولقبك العلمي · Your name and title]
