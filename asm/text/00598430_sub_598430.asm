.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN14CBaseModelInfo11Get2dEffectEi:near
public sub_598430
public loc_598450
public loc_598484
public loc_59848d
.text segment byte public use32 'CODE'
sub_598430:
push ebp
push esi
mov esi, dword ptr [esp + 0Ch]
mov eax, dword ptr [esi]
movsx ecx, word ptr [eax + 022h]
mov ebp, dword ptr [ecx*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov al, byte ptr [ebp + 0Dh]
push edi
xor edi, edi
test al, al
jbe short loc_59848d
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_598450:
cmp edi, dword ptr [esi + 028h]
je short loc_598484
push edi
mov ecx, ebp
call near ptr _ZN14CBaseModelInfo11Get2dEffectEi
cmp byte ptr [eax + 0Ch], 5
jne short loc_598484
mov edx, dword ptr [esi + 8]
mov cl, byte ptr [edx + 011h]
cmp cl, byte ptr [eax + 011h]
jne short loc_598484
mov ecx, dword ptr [esi + 4]
cmp ecx, 8
jge short loc_598484
mov dword ptr [esi + ecx*4 + 8], eax
mov edx, dword ptr [esi + 4]
mov dword ptr [esi + edx*4 + 028h], edi
inc dword ptr [esi + 4]
loc_598484:
movzx eax, byte ptr [ebp + 0Dh]
inc edi
cmp edi, eax
jl short loc_598450
loc_59848d:
pop edi
pop esi
pop ebp
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
