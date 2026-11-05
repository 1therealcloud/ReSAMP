.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z20RpClumpForAllAtomicsP7RpClumpPFP8RpAtomicS2_PvES3_:near
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN7CKeyGen15GetUppercaseKeyEPKc:near
extern sub_5b1a90:near
extern unk_8d0f68:byte
extern unk_bc4040:byte
extern unk_bc4058:byte
public sub_5b1ab0
public loc_5b1ac3
public loc_5b1ae1
public loc_5b1af4
public loc_5b1b03
.text segment byte public use32 'CODE'
sub_5b1ab0:
mov al, byte ptr ds:[unk_bc4058]
test al, al
jne short loc_5b1ae1
push esi
mov byte ptr ds:[unk_bc4058], 1
xor esi, esi
loc_5b1ac3:
mov eax, dword ptr [esi + unk_8d0f68]
push eax
call near ptr _ZN7CKeyGen15GetUppercaseKeyEPKc
mov dword ptr [esi + unk_bc4040], eax
add esi, 4
add esp, 4
cmp esi, 018h
jl short loc_5b1ac3
pop esi
loc_5b1ae1:
mov ecx, dword ptr [esp + 4]
mov eax, dword ptr [ecx*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov ecx, dword ptr [eax + 4]
mov eax, offset unk_bc4040
loc_5b1af4:
cmp ecx, dword ptr [eax]
je short loc_5b1b03
add eax, 4
cmp eax, offset unk_bc4058
jl short loc_5b1af4
ret
loc_5b1b03:
mov edx, dword ptr [esp + 8]
push 0
push offset sub_5b1a90
push edx
call near ptr _Z20RpClumpForAllAtomicsP7RpClumpPFP8RpAtomicS2_PvES3_
add esp, 0Ch
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
