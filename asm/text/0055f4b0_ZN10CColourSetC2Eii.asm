.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern timeCyc:byte
extern unk_858c58:byte
extern unk_b7a090:byte
extern unk_b7a148:byte
extern unk_b7a200:byte
extern unk_b7a2b8:byte
extern unk_b7a370:byte
extern unk_b7a428:byte
extern unk_b7a4e0:byte
extern unk_b7a598:byte
extern unk_b7a650:byte
extern unk_b7a708:byte
extern unk_b7a7c0:byte
extern unk_b7a878:byte
extern unk_b7a930:byte
extern unk_b7a9e8:byte
extern unk_b7aaa0:byte
extern unk_b7ab58:byte
extern unk_b7ac10:byte
extern unk_b7acc8:byte
extern unk_b7ad80:byte
extern unk_b7ae38:byte
extern unk_b7aef0:byte
extern unk_b7afa8:byte
extern unk_b7b060:byte
extern unk_b7b1d0:byte
extern unk_b7b340:byte
extern unk_b7b3f8:byte
extern unk_b7b4b0:byte
extern unk_b7b568:byte
extern unk_b7b620:byte
extern unk_b7b6d8:byte
extern unk_b7b790:byte
extern unk_b7b848:byte
extern unk_b7b900:byte
extern unk_b7b9b8:byte
extern unk_b7ba70:byte
extern unk_b7bb28:byte
extern unk_b7bbe0:byte
extern unk_b7bc98:byte
extern unk_b7bd50:byte
extern unk_b7be08:byte
extern unk_b7bec0:byte
extern unk_b7bf78:byte
extern unk_b7c030:byte
extern unk_b7c0e8:byte
extern unk_b7c1a0:byte
extern unk_b7c258:byte
extern unk_b7c310:byte
extern unk_b7c3c8:byte
public _ZN10CColourSetC2Eii
.text segment byte public use32 'CODE'
_ZN10CColourSetC2Eii:
mov edx, dword ptr [esp + 4]
mov eax, ecx
imul edx, edx, 017h
push esi
mov esi, dword ptr [esp + 0Ch]
lea ecx, [edx + esi*1]
push edi
movzx edi, byte ptr [ecx + unk_b7c3c8]
mov dword ptr [esp + 0Ch], edi
fild dword ptr [esp + 0Ch]
fstp dword ptr [eax]
movzx edi, byte ptr [ecx + unk_b7c310]
mov dword ptr [esp + 0Ch], edi
fild dword ptr [esp + 0Ch]
fstp dword ptr [eax + 4]
movzx edi, byte ptr [ecx + unk_b7c258]
mov dword ptr [esp + 0Ch], edi
fild dword ptr [esp + 0Ch]
fstp dword ptr [eax + 8]
movzx edi, byte ptr [ecx + unk_b7c1a0]
mov dword ptr [esp + 0Ch], edi
fild dword ptr [esp + 0Ch]
fstp dword ptr [eax + 0Ch]
movzx edi, byte ptr [ecx + unk_b7c0e8]
mov dword ptr [esp + 0Ch], edi
fild dword ptr [esp + 0Ch]
fstp dword ptr [eax + 010h]
movzx edi, byte ptr [ecx + unk_b7c030]
mov dword ptr [esp + 0Ch], edi
fild dword ptr [esp + 0Ch]
fstp dword ptr [eax + 014h]
movzx di, byte ptr [ecx + unk_b7bf78]
mov word ptr [eax + 024h], di
movzx di, byte ptr [ecx + unk_b7bec0]
mov word ptr [eax + 026h], di
movzx di, byte ptr [ecx + unk_b7be08]
mov word ptr [eax + 028h], di
movzx di, byte ptr [ecx + unk_b7bd50]
mov word ptr [eax + 02Ah], di
movzx di, byte ptr [ecx + unk_b7bc98]
mov word ptr [eax + 02Ch], di
movzx di, byte ptr [ecx + unk_b7bbe0]
mov word ptr [eax + 02Eh], di
movzx di, byte ptr [ecx + unk_b7bb28]
mov word ptr [eax + 030h], di
movzx di, byte ptr [ecx + unk_b7ba70]
mov word ptr [eax + 032h], di
movzx di, byte ptr [ecx + unk_b7b9b8]
mov word ptr [eax + 034h], di
movzx di, byte ptr [ecx + unk_b7b900]
mov word ptr [eax + 036h], di
movzx di, byte ptr [ecx + unk_b7b848]
mov word ptr [eax + 038h], di
movzx di, byte ptr [ecx + unk_b7b790]
mov word ptr [eax + 03Ah], di
movsx edi, byte ptr [ecx + unk_b7b6d8]
mov dword ptr [esp + 0Ch], edi
fild dword ptr [esp + 0Ch]
fstp dword ptr [eax + 03Ch]
movsx edi, byte ptr [ecx + unk_b7b620]
mov dword ptr [esp + 0Ch], edi
fild dword ptr [esp + 0Ch]
fstp dword ptr [eax + 040h]
movsx edi, byte ptr [ecx + unk_b7b568]
mov dword ptr [esp + 0Ch], edi
fild dword ptr [esp + 0Ch]
fstp dword ptr [eax + 044h]
movzx di, byte ptr [ecx + unk_b7b4b0]
mov word ptr [eax + 048h], di
movzx di, byte ptr [ecx + unk_b7b3f8]
mov word ptr [eax + 04Ah], di
movzx di, byte ptr [ecx + unk_b7b340]
mov word ptr [eax + 04Ch], di
movsx edi, word ptr [ecx*2 + unk_b7b1d0]
mov dword ptr [esp + 0Ch], edi
fild dword ptr [esp + 0Ch]
fstp dword ptr [eax + 050h]
movsx edi, word ptr [ecx*2 + unk_b7b060]
mov dword ptr [esp + 0Ch], edi
fild dword ptr [esp + 0Ch]
fstp dword ptr [eax + 054h]
movzx edi, byte ptr [ecx + unk_b7afa8]
mov dword ptr [esp + 0Ch], edi
fild dword ptr [esp + 0Ch]
fstp dword ptr [eax + 058h]
movzx di, byte ptr [ecx + unk_b7aef0]
mov word ptr [eax + 05Ch], di
movzx di, byte ptr [ecx + unk_b7ae38]
mov word ptr [eax + 05Eh], di
movzx di, byte ptr [ecx + unk_b7ad80]
mov word ptr [eax + 060h], di
movzx di, byte ptr [ecx + unk_b7acc8]
mov word ptr [eax + 062h], di
movzx cx, byte ptr [ecx + unk_b7ac10]
mov word ptr [eax + 064h], cx
movzx cx, byte ptr [edx + esi*1 + unk_b7ab58]
mov word ptr [eax + 066h], cx
movzx ecx, byte ptr [edx + esi*1 + unk_b7aaa0]
mov dword ptr [esp + 0Ch], ecx
pop edi
fild dword ptr [esp + 8]
fstp dword ptr [eax + 068h]
movzx ecx, byte ptr [edx + esi*1 + unk_b7a9e8]
mov dword ptr [esp + 8], ecx
fild dword ptr [esp + 8]
fstp dword ptr [eax + 06Ch]
movzx ecx, byte ptr [edx + esi*1 + unk_b7a930]
mov dword ptr [esp + 8], ecx
fild dword ptr [esp + 8]
fstp dword ptr [eax + 070h]
movzx ecx, byte ptr [edx + esi*1 + unk_b7a878]
mov dword ptr [esp + 8], ecx
fild dword ptr [esp + 8]
fstp dword ptr [eax + 074h]
movzx ecx, byte ptr [edx + esi*1 + unk_b7a7c0]
mov dword ptr [esp + 8], ecx
fild dword ptr [esp + 8]
fstp dword ptr [eax + 078h]
movzx ecx, byte ptr [edx + esi*1 + unk_b7a708]
mov dword ptr [esp + 8], ecx
fild dword ptr [esp + 8]
fstp dword ptr [eax + 07Ch]
movzx ecx, byte ptr [edx + esi*1 + unk_b7a650]
mov dword ptr [esp + 8], ecx
fild dword ptr [esp + 8]
fstp dword ptr [eax + 080h]
movzx ecx, byte ptr [edx + esi*1 + unk_b7a598]
mov dword ptr [esp + 8], ecx
fild dword ptr [esp + 8]
fstp dword ptr [eax + 084h]
movzx ecx, byte ptr [edx + esi*1 + unk_b7a4e0]
mov dword ptr [esp + 8], ecx
fild dword ptr [esp + 8]
fstp dword ptr [eax + 088h]
movzx ecx, byte ptr [edx + esi*1 + unk_b7a428]
mov dword ptr [esp + 8], ecx
fild dword ptr [esp + 8]
fstp dword ptr [eax + 08Ch]
movzx ecx, byte ptr [edx + esi*1 + unk_b7a370]
mov dword ptr [esp + 8], ecx
fild dword ptr [esp + 8]
fstp dword ptr [eax + 090h]
movzx ecx, byte ptr [edx + esi*1 + unk_b7a2b8]
mov dword ptr [esp + 8], ecx
fild dword ptr [esp + 8]
fstp dword ptr [eax + 094h]
movzx ecx, byte ptr [edx + esi*1 + unk_b7a200]
mov dword ptr [esp + 8], ecx
fild dword ptr [esp + 8]
fstp dword ptr [eax + 098h]
movzx ecx, byte ptr [edx + esi*1 + unk_b7a148]
mov dword ptr [eax + 09Ch], ecx
movzx cx, byte ptr [edx + esi*1 + unk_b7a090]
mov word ptr [eax + 0A0h], cx
movzx edx, byte ptr [edx + esi*1 + timeCyc]
mov dword ptr [esp + 8], edx
mov dword ptr [eax + 0A8h], 03F800000h
pop esi
fild dword ptr [esp + 4]
fmul dword ptr ds:[unk_858c58]
fstp dword ptr [eax + 0A4h]
ret 8
db 090h,090h,090h
.text ends
end
