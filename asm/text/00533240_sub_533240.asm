.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern sub_71acd0:near
public sub_533240
public loc_533276
.text segment byte public use32 'CODE'
sub_533240:
push esi
mov esi, ecx
movsx eax, word ptr [esi + 022h]
mov ecx, dword ptr [eax*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
xor edx, edx
mov dx, word ptr [ecx + 012h]
and edx, 07800h
cmp edx, 02800h
je short loc_533276
push esi
call near ptr sub_71acd0
mov eax, dword ptr [esi + 01Ch]
add esp, 4
and eax, 0FFFFFF7Fh
mov dword ptr [esi + 01Ch], eax
loc_533276:
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
