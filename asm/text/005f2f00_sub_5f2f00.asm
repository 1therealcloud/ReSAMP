.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN10CPlaceable14AllocateMatrixEv:near
extern _ZN8CColLineC2ERK7CVectorS2_:near
extern _ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix:near
extern sub_417730:near
public sub_5f2f00
public loc_5f2f44
.text segment byte public use32 'CODE'
sub_5f2f00:
mov eax, dword ptr [esp + 8]
mov ecx, dword ptr [esp + 4]
sub esp, 020h
push esi
push edi
push eax
push ecx
lea ecx, [esp + 010h]
call near ptr _ZN8CColLineC2ERK7CVectorS2_
mov esi, dword ptr [esp + 034h]
movsx edx, word ptr [esi + 022h]
mov eax, dword ptr [edx*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov edi, dword ptr [eax + 014h]
mov eax, dword ptr [esi + 014h]
test eax, eax
jne short loc_5f2f44
mov ecx, esi
call near ptr _ZN10CPlaceable14AllocateMatrixEv
mov ecx, dword ptr [esi + 014h]
push ecx
lea ecx, [esi + 4]
call near ptr _ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix
loc_5f2f44:
mov esi, dword ptr [esi + 014h]
push 0
push 0
push edi
lea edx, [esp + 014h]
push esi
push edx
call near ptr sub_417730
add esp, 014h
neg al
pop edi
pop esi
sbb eax, eax
inc eax
add esp, 020h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
