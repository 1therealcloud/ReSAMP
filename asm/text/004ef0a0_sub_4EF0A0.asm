.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CEntity17RegisterReferenceEPPS_:near
public _sub_4EF0A0
public loc_4ef193
.text segment byte public use32 'CODE'
_sub_4EF0A0:
mov eax, dword ptr [esp + 4]
push esi
mov esi, ecx
mov cx, word ptr [eax]
mov word ptr [esi], cx
mov dx, word ptr [eax + 2]
mov word ptr [esi + 2], dx
mov ecx, dword ptr [eax + 4]
mov dword ptr [esi + 4], ecx
mov edx, dword ptr [eax + 0Ch]
mov dword ptr [esi + 0Ch], edx
mov ecx, dword ptr [eax + 010h]
mov dword ptr [esi + 010h], ecx
mov edx, dword ptr [eax + 014h]
mov dword ptr [esi + 014h], edx
mov ecx, dword ptr [eax + 018h]
mov dword ptr [esi + 018h], ecx
mov edx, dword ptr [eax + 01Ch]
mov dword ptr [esi + 01Ch], edx
mov ecx, dword ptr [eax + 020h]
mov dword ptr [esi + 020h], ecx
push edi
lea edx, [eax + 024h]
mov edi, dword ptr [edx]
lea ecx, [esi + 024h]
mov dword ptr [ecx], edi
mov edi, dword ptr [edx + 4]
mov dword ptr [ecx + 4], edi
mov edx, dword ptr [edx + 8]
mov dword ptr [ecx + 8], edx
lea ecx, [eax + 030h]
mov edi, dword ptr [ecx]
lea edx, [esi + 030h]
mov dword ptr [edx], edi
mov edi, dword ptr [ecx + 4]
mov dword ptr [edx + 4], edi
mov ecx, dword ptr [ecx + 8]
mov dword ptr [edx + 8], ecx
mov edx, dword ptr [eax + 03Ch]
mov dword ptr [esi + 03Ch], edx
mov ecx, dword ptr [eax + 040h]
mov dword ptr [esi + 040h], ecx
mov edx, dword ptr [eax + 044h]
mov dword ptr [esi + 044h], edx
mov ecx, dword ptr [eax + 048h]
mov dword ptr [esi + 048h], ecx
mov edx, dword ptr [eax + 04Ch]
mov dword ptr [esi + 04Ch], edx
mov ecx, dword ptr [eax + 050h]
mov dword ptr [esi + 050h], ecx
mov dl, byte ptr [eax + 054h]
mov byte ptr [esi + 054h], dl
mov cx, word ptr [eax + 056h]
mov word ptr [esi + 056h], cx
mov dx, word ptr [eax + 058h]
mov word ptr [esi + 058h], dx
mov cx, word ptr [eax + 05Ch]
mov word ptr [esi + 05Ch], cx
mov dx, word ptr [eax + 05Eh]
mov word ptr [esi + 05Eh], dx
mov ecx, dword ptr [eax + 060h]
mov dword ptr [esi + 060h], ecx
mov edx, dword ptr [eax + 064h]
mov dword ptr [esi + 064h], edx
mov cx, word ptr [eax + 068h]
mov word ptr [esi + 068h], cx
mov edx, dword ptr [eax + 06Ch]
mov dword ptr [esi + 06Ch], edx
mov cx, word ptr [eax + 070h]
mov word ptr [esi + 070h], cx
lea ecx, [esi + 8]
mov dword ptr [ecx], 0
mov edx, dword ptr [eax + 8]
test edx, edx
je short loc_4ef193
mov dword ptr [ecx], edx
push ecx
mov ecx, dword ptr [eax + 8]
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
loc_4ef193:
pop edi
mov eax, esi
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h
.text ends
end
