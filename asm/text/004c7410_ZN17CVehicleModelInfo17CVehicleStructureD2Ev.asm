.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CVehicleStructInternal__destructor:near
extern _Z14RwFrameDestroyP7RwFrame:near
extern _Z15RpAtomicDestroyP8RpAtomic:near
extern __vector_destructor:near
public _ZN17CVehicleModelInfo17CVehicleStructureD2Ev
public loc_4c7428
public loc_4c744d
.text segment byte public use32 'CODE'
_ZN17CVehicleModelInfo17CVehicleStructureD2Ev:
push ebp
mov ebp, ecx
mov al, byte ptr [ebp + 030Ch]
push esi
xor esi, esi
test al, al
jle short loc_4c744d
push ebx
push edi
lea edi, [ebp + 02F4h]
loc_4c7428:
mov eax, dword ptr [edi]
mov ebx, dword ptr [eax + 4]
push eax
call near ptr _Z15RpAtomicDestroyP8RpAtomic
push ebx
call near ptr _Z14RwFrameDestroyP7RwFrame
movsx eax, byte ptr [ebp + 030Ch]
add esp, 8
inc esi
add edi, 4
cmp esi, eax
jl short loc_4c7428
pop edi
pop ebx
loc_4c744d:
push offset CVehicleStructInternal__destructor
push 012h
push 020h
add ebp, 0B4h
push ebp
call near ptr __vector_destructor
pop esi
pop ebp
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
