.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN12CFireManager4InitEv
public loc_538c00
.text segment byte public use32 'CODE'
_ZN12CFireManager4InitEv:
sub esp, 014h
push ebx
push ebp
mov eax, ecx
push esi
mov dword ptr [esp + 010h], eax
push edi
mov dword ptr [esp + 018h], 0
mov edi, dword ptr [esp + 018h]
mov dword ptr [esp + 01Ch], 0
mov esi, dword ptr [esp + 01Ch]
mov dword ptr [esp + 020h], 0
mov ebp, dword ptr [esp + 020h]
add eax, 02Ch
mov dword ptr [esp + 010h], 6
xor edx, edx
mov bl, 03Ch
loc_538c00:
lea ecx, [eax - 028h]
mov dword ptr [ecx], edi
mov dword ptr [ecx + 4], esi
mov dword ptr [ecx + 8], ebp
mov cl, byte ptr [eax - 02Ch]
and cl, 0F4h
or cl, 014h
mov byte ptr [eax - 02Ch], cl
mov ecx, eax
mov dword ptr [ecx], edi
mov dword ptr [ecx + 4], esi
mov dword ptr [ecx + 8], ebp
mov cl, byte ptr [eax - 4]
and cl, 0F4h
or cl, 014h
mov byte ptr [eax - 4], cl
lea ecx, [eax + 028h]
mov dword ptr [ecx], edi
mov dword ptr [ecx + 4], esi
mov dword ptr [ecx + 8], ebp
mov cl, byte ptr [eax + 024h]
and cl, 0F4h
or cl, 014h
mov byte ptr [eax + 024h], cl
lea ecx, [eax + 050h]
mov dword ptr [ecx], edi
mov dword ptr [ecx + 4], esi
mov dword ptr [ecx + 8], ebp
mov cl, byte ptr [eax + 04Ch]
and cl, 0F4h
or cl, 014h
mov byte ptr [eax + 04Ch], cl
lea ecx, [eax + 078h]
mov dword ptr [ecx], edi
mov dword ptr [ecx + 4], esi
mov word ptr [eax - 02Ah], 1
mov dword ptr [ecx + 8], ebp
mov cl, byte ptr [eax + 074h]
mov dword ptr [eax - 014h], edx
mov dword ptr [eax - 01Ch], edx
mov dword ptr [eax - 018h], edx
mov dword ptr [eax - 010h], 03F800000h
mov dword ptr [eax - 8], edx
mov byte ptr [eax - 0Ch], 064h
mov byte ptr [eax - 0Bh], bl
mov word ptr [eax - 2], 1
mov dword ptr [eax + 014h], edx
mov dword ptr [eax + 0Ch], edx
mov dword ptr [eax + 010h], edx
mov dword ptr [eax + 018h], 03F800000h
mov dword ptr [eax + 020h], edx
mov byte ptr [eax + 01Ch], 064h
mov byte ptr [eax + 01Dh], bl
mov word ptr [eax + 026h], 1
and cl, 0F4h
mov dword ptr [eax + 03Ch], edx
mov dword ptr [eax + 034h], edx
mov dword ptr [eax + 038h], edx
mov dword ptr [eax + 040h], 03F800000h
mov dword ptr [eax + 048h], edx
mov byte ptr [eax + 044h], 064h
mov byte ptr [eax + 045h], bl
mov word ptr [eax + 04Eh], 1
or cl, 014h
mov dword ptr [eax + 064h], edx
mov dword ptr [eax + 05Ch], edx
mov dword ptr [eax + 060h], edx
mov dword ptr [eax + 068h], 03F800000h
mov dword ptr [eax + 070h], edx
mov byte ptr [eax + 06Ch], 064h
mov byte ptr [eax + 06Dh], bl
mov word ptr [eax + 076h], 1
mov dword ptr [eax + 08Ch], edx
mov dword ptr [eax + 084h], edx
mov dword ptr [eax + 088h], edx
mov dword ptr [eax + 090h], 03F800000h
mov byte ptr [eax + 074h], cl
mov dword ptr [eax + 098h], edx
mov byte ptr [eax + 094h], 064h
mov byte ptr [eax + 095h], bl
mov word ptr [eax + 09Eh], 1
lea ecx, [eax + 0A0h]
mov dword ptr [ecx], edi
mov dword ptr [ecx + 4], esi
mov dword ptr [ecx + 8], ebp
mov cl, byte ptr [eax + 09Ch]
and cl, 0F4h
or cl, 014h
mov byte ptr [eax + 09Ch], cl
lea ecx, [eax + 0C8h]
mov dword ptr [ecx], edi
mov dword ptr [ecx + 4], esi
mov dword ptr [ecx + 8], ebp
mov cl, byte ptr [eax + 0C4h]
and cl, 0F4h
or cl, 014h
mov byte ptr [eax + 0C4h], cl
lea ecx, [eax + 0F0h]
mov dword ptr [ecx], edi
mov dword ptr [ecx + 4], esi
mov dword ptr [ecx + 8], ebp
mov cl, byte ptr [eax + 0ECh]
and cl, 0F4h
or cl, 014h
mov byte ptr [eax + 0ECh], cl
lea ecx, [eax + 0118h]
mov dword ptr [ecx], edi
mov dword ptr [ecx + 4], esi
mov dword ptr [ecx + 8], ebp
mov cl, byte ptr [eax + 0114h]
and cl, 0F4h
or cl, 014h
mov byte ptr [eax + 0114h], cl
lea ecx, [eax + 0140h]
mov dword ptr [ecx], edi
mov dword ptr [ecx + 4], esi
mov dword ptr [ecx + 8], ebp
mov cl, byte ptr [eax + 013Ch]
mov dword ptr [eax + 0B4h], edx
mov dword ptr [eax + 0ACh], edx
mov dword ptr [eax + 0B0h], edx
mov dword ptr [eax + 0B8h], 03F800000h
mov dword ptr [eax + 0C0h], edx
mov byte ptr [eax + 0BCh], 064h
mov byte ptr [eax + 0BDh], bl
mov word ptr [eax + 0C6h], 1
mov dword ptr [eax + 0DCh], edx
mov dword ptr [eax + 0D4h], edx
mov dword ptr [eax + 0D8h], edx
mov dword ptr [eax + 0E0h], 03F800000h
mov dword ptr [eax + 0E8h], edx
mov byte ptr [eax + 0E4h], 064h
mov byte ptr [eax + 0E5h], bl
and cl, 0F4h
mov word ptr [eax + 0EEh], 1
mov dword ptr [eax + 0104h], edx
mov dword ptr [eax + 0FCh], edx
mov dword ptr [eax + 0100h], edx
mov dword ptr [eax + 0108h], 03F800000h
mov dword ptr [eax + 0110h], edx
mov byte ptr [eax + 010Ch], 064h
mov byte ptr [eax + 010Dh], bl
or cl, 014h
mov word ptr [eax + 0116h], 1
mov dword ptr [eax + 012Ch], edx
mov dword ptr [eax + 0124h], edx
mov dword ptr [eax + 0128h], edx
mov dword ptr [eax + 0130h], 03F800000h
mov dword ptr [eax + 0138h], edx
mov byte ptr [eax + 0134h], 064h
mov byte ptr [eax + 0135h], bl
mov byte ptr [eax + 013Ch], cl
mov ecx, dword ptr [esp + 010h]
mov word ptr [eax + 013Eh], 1
mov dword ptr [eax + 0154h], edx
mov dword ptr [eax + 014Ch], edx
mov dword ptr [eax + 0150h], edx
mov dword ptr [eax + 0158h], 03F800000h
mov dword ptr [eax + 0160h], edx
mov byte ptr [eax + 015Ch], 064h
mov byte ptr [eax + 015Dh], bl
add eax, 0190h
dec ecx
mov dword ptr [esp + 010h], ecx
jne near ptr loc_538c00
mov edx, dword ptr [esp + 014h]
pop edi
pop esi
pop ebp
mov dword ptr [edx + 0960h], 0F423Fh
pop ebx
add esp, 014h
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
