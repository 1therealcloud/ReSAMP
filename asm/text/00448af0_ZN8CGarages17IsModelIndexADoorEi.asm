.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
public _ZN8CGarages17IsModelIndexADoorEi
public loc_448b2a
.text segment byte public use32 'CODE'
_ZN8CGarages17IsModelIndexADoorEi:
mov eax, dword ptr [esp + 4]
test eax, eax
push esi
jl short loc_448b2a
mov esi, dword ptr [eax*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
test esi, esi
je short loc_448b2a
mov eax, dword ptr [esi]
mov ecx, esi
call dword ptr [eax + 4]
test eax, eax
je short loc_448b2a
mov edx, dword ptr [esi]
mov ecx, esi
call dword ptr [edx + 4]
movzx eax, word ptr [eax + 012h]
and eax, 07800h
cmp eax, 03800h
jne short loc_448b2a
mov al, 1
pop esi
ret
loc_448b2a:
xor al, al
pop esi
ret
db 090h,090h
.text ends
end
