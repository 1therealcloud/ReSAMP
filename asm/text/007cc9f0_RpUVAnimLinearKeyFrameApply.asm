.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z14RwMatrixUpdateP11RwMatrixTag:near
public _RpUVAnimLinearKeyFrameApply
.text segment byte public use32 'CODE'
_RpUVAnimLinearKeyFrameApply:
mov ecx, dword ptr [esp + 8]
mov eax, dword ptr [esp + 4]
push esi
push eax
mov edx, dword ptr [ecx + 8]
mov dword ptr [eax], edx
mov edx, dword ptr [ecx + 0Ch]
mov dword ptr [eax + 4], edx
xor edx, edx
mov dword ptr [eax + 8], edx
mov esi, dword ptr [ecx + 010h]
mov dword ptr [eax + 010h], esi
mov esi, dword ptr [ecx + 014h]
mov dword ptr [eax + 014h], esi
mov dword ptr [eax + 018h], edx
mov dword ptr [eax + 020h], edx
mov dword ptr [eax + 024h], edx
mov dword ptr [eax + 028h], edx
mov esi, dword ptr [ecx + 018h]
mov dword ptr [eax + 030h], esi
mov ecx, dword ptr [ecx + 01Ch]
mov dword ptr [eax + 034h], ecx
mov dword ptr [eax + 038h], edx
call near ptr _Z14RwMatrixUpdateP11RwMatrixTag
add esp, 4
pop esi
ret
db 090h,090h,090h,090h,090h
.text ends
end
