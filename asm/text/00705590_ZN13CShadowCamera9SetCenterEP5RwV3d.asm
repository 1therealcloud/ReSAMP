.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwFrameOrthoNormalize:near
extern _Z14RwMatrixUpdateP11RwMatrixTag:near
extern _Z20RwFrameUpdateObjectsP7RwFrame:near
extern unk_858f40:byte
public _ZN13CShadowCamera9SetCenterEP5RwV3d
.text segment byte public use32 'CODE'
_ZN13CShadowCamera9SetCenterEP5RwV3d:
mov edx, dword ptr [esp + 4]
push ebx
push ebp
mov ebp, dword ptr [edx]
push esi
mov esi, ecx
mov eax, dword ptr [esi]
push edi
mov edi, dword ptr [eax + 4]
lea ecx, [edi + 010h]
lea eax, [ecx + 030h]
mov ebx, eax
mov dword ptr [ebx], ebp
mov ebp, dword ptr [edx + 4]
mov dword ptr [ebx + 4], ebp
mov edx, dword ptr [edx + 8]
mov dword ptr [ebx + 8], edx
mov edx, dword ptr [esi]
fld dword ptr [edx + 084h]
push ecx
fmul dword ptr ds:[unk_858f40]
fmul dword ptr [ecx + 020h]
fadd dword ptr [eax]
fstp dword ptr [eax]
mov edx, dword ptr [esi]
fld dword ptr [edx + 084h]
fmul dword ptr ds:[unk_858f40]
fmul dword ptr [ecx + 024h]
fadd dword ptr [eax + 4]
fstp dword ptr [eax + 4]
mov edx, dword ptr [esi]
fld dword ptr [edx + 084h]
fmul dword ptr ds:[unk_858f40]
fmul dword ptr [ecx + 028h]
fadd dword ptr [eax + 8]
fstp dword ptr [eax + 8]
call near ptr _Z14RwMatrixUpdateP11RwMatrixTag
push edi
call near ptr _Z20RwFrameUpdateObjectsP7RwFrame
push edi
call near ptr _RwFrameOrthoNormalize
mov eax, dword ptr [esi]
add esp, 0Ch
pop edi
pop esi
pop ebp
pop ebx
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
