.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN11CSaveGarage25CopyGarageOutOfSaveGarageEP7CGarage
public loc_5d3145
.text segment byte public use32 'CODE'
_ZN11CSaveGarage25CopyGarageOutOfSaveGarageEP7CGarage:
mov dl, byte ptr [ecx]
mov eax, dword ptr [esp + 4]
mov byte ptr [eax + 04Ch], dl
mov dl, byte ptr [ecx + 1]
mov byte ptr [eax + 04Dh], dl
mov dl, byte ptr [ecx + 2]
mov byte ptr [eax + 04Eh], dl
mov edx, dword ptr [ecx + 4]
mov dword ptr [eax], edx
mov edx, dword ptr [ecx + 8]
mov dword ptr [eax + 4], edx
mov edx, dword ptr [ecx + 0Ch]
mov dword ptr [eax + 8], edx
mov edx, dword ptr [ecx + 010h]
mov dword ptr [eax + 0Ch], edx
mov edx, dword ptr [ecx + 014h]
mov dword ptr [eax + 010h], edx
mov edx, dword ptr [ecx + 018h]
mov dword ptr [eax + 014h], edx
mov edx, dword ptr [ecx + 01Ch]
mov dword ptr [eax + 018h], edx
mov edx, dword ptr [ecx + 020h]
mov dword ptr [eax + 01Ch], edx
mov edx, dword ptr [ecx + 024h]
mov dword ptr [eax + 020h], edx
mov edx, dword ptr [ecx + 028h]
mov dword ptr [eax + 024h], edx
mov edx, dword ptr [ecx + 02Ch]
mov dword ptr [eax + 028h], edx
mov edx, dword ptr [ecx + 030h]
mov dword ptr [eax + 02Ch], edx
mov edx, dword ptr [ecx + 034h]
mov dword ptr [eax + 030h], edx
mov edx, dword ptr [ecx + 038h]
mov dword ptr [eax + 034h], edx
mov edx, dword ptr [ecx + 03Ch]
push esi
push edi
mov dword ptr [eax + 038h], edx
mov edx, dword ptr [ecx + 040h]
lea esi, [ecx + 044h]
lea edi, [eax + 044h]
mov dword ptr [eax + 03Ch], edx
mov dword ptr [eax + 040h], 0
sub edi, esi
loc_5d3145:
mov dl, byte ptr [esi]
mov byte ptr [edi + esi*1], dl
inc esi
test dl, dl
jne short loc_5d3145
mov cl, byte ptr [ecx + 04Ch]
pop edi
mov byte ptr [eax + 04Fh], cl
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h
.text ends
end
