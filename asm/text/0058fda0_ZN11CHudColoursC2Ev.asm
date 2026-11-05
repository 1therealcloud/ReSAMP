.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN5CRGBAC2Ev:near
extern _ZN5CRGBAD2Ev:near
extern __vector_constructor:near
public _ZN11CHudColoursC2Ev
.text segment byte public use32 'CODE'
_ZN11CHudColoursC2Ev:
push esi
push offset _ZN5CRGBAD2Ev
push offset _ZN5CRGBAC2Ev
push 0Fh
mov esi, ecx
push 4
push esi
call near ptr __vector_constructor
mov al, 0FFh
mov cl, 0E1h
mov byte ptr [esi + 010h], cl
mov byte ptr [esi + 011h], cl
mov byte ptr [esi + 012h], cl
xor cl, cl
mov dl, 096h
mov byte ptr [esi + 3], al
mov byte ptr [esi + 7], al
mov byte ptr [esi + 0Bh], al
mov byte ptr [esi + 0Fh], al
mov byte ptr [esi + 013h], al
mov byte ptr [esi + 017h], al
mov byte ptr [esi + 01Bh], al
mov byte ptr [esi + 01Fh], al
mov byte ptr [esi + 023h], al
mov byte ptr [esi + 027h], al
mov byte ptr [esi + 02Bh], al
mov byte ptr [esi + 02Fh], al
mov byte ptr [esi + 033h], al
mov byte ptr [esi + 037h], al
mov byte ptr [esi + 038h], al
mov byte ptr [esi + 039h], al
mov byte ptr [esi + 03Bh], al
mov byte ptr [esi], 0B4h
mov byte ptr [esi + 1], 019h
mov byte ptr [esi + 2], 01Dh
mov byte ptr [esi + 4], 036h
mov byte ptr [esi + 5], 068h
mov byte ptr [esi + 6], 02Ch
mov byte ptr [esi + 8], 032h
mov byte ptr [esi + 9], 03Ch
mov byte ptr [esi + 0Ah], 07Fh
mov byte ptr [esi + 0Ch], 0ACh
mov byte ptr [esi + 0Dh], 0CBh
mov byte ptr [esi + 0Eh], 0F1h
mov byte ptr [esi + 014h], cl
mov byte ptr [esi + 015h], cl
mov byte ptr [esi + 016h], cl
mov byte ptr [esi + 018h], 090h
mov byte ptr [esi + 019h], 062h
mov byte ptr [esi + 01Ah], 010h
mov byte ptr [esi + 01Ch], 0A8h
mov byte ptr [esi + 01Dh], 06Eh
mov byte ptr [esi + 01Eh], 0FCh
mov byte ptr [esi + 020h], dl
mov byte ptr [esi + 021h], dl
mov byte ptr [esi + 022h], dl
mov byte ptr [esi + 024h], 068h
mov byte ptr [esi + 025h], 0Fh
mov byte ptr [esi + 026h], 011h
mov byte ptr [esi + 028h], 026h
mov byte ptr [esi + 029h], 047h
mov byte ptr [esi + 02Ah], 01Fh
mov byte ptr [esi + 02Ch], 0E2h
mov byte ptr [esi + 02Dh], 0C0h
mov byte ptr [esi + 02Eh], 063h
mov byte ptr [esi + 030h], 04Ah
mov byte ptr [esi + 031h], 05Ah
mov byte ptr [esi + 032h], 06Bh
mov byte ptr [esi + 034h], 014h
mov byte ptr [esi + 035h], 019h
mov byte ptr [esi + 036h], 0C8h
mov byte ptr [esi + 03Ah], cl
mov eax, esi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
