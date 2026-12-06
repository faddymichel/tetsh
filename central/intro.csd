<CsoundSynthesizer>

<CsOptions>

-o dac

</CsOptions>

<CsInstruments>

sr = 12000
ksmps = 64
nchnls = 1
0dbfs = 1

instr 1

p1 += rnd ( .999 )

iFrequency init A4 * 2^( p4 / 8 )
iAmplitude init sqrt ( 2^8 / iFrequency )

iAttack init p3 * 2^-16
iDecay init p3 - iAttack

anAmplitude transeg 0, iAttack, -2^8, iAmplitude, iDecay, 2^4, 0
aModulator poscil3 1, iFrequency * 2^-5

aNote poscil3 anAmplitude * aModulator, iFrequency

out aNote

endin

</CsInstruments>

<CsScore>

t 0 105

i 1 0 .5 0
i . ^+1

i . ^+3 . -1.5
i . ^+1 . 0

i . ^+3 . 1.5
i . ^+1 . 0

</CsScore>

</CsoundSynthesizer>
