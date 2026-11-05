.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z12RwStreamSkipP8RwStreamj:near
extern _Z13RpClumpCreatev:near
extern _Z14RpClumpDestroyP7RpClump:near
extern _Z16RpClumpAddAtomicP7RpClumpP8RpAtomic:near
extern _Z17RwStreamFindChunkP8RwStreamjPjS1_:near
extern __rwFrameListDeinitialize:near
extern dummy_72E360:near
extern frameList:byte
extern sub_72e220:near
extern sub_72e270:near
extern unk_c87ae8:byte
extern unk_c87afc:byte
extern unk_c87b00:byte
public sub_72e620
public loc_72e630
public loc_72e65b
public loc_72e680
public loc_72e696
public loc_72e6d8
.text segment byte public use32 'CODE'
sub_72e620:
push ecx
push ebp
call near ptr _Z13RpClumpCreatev
mov ebp, eax
test ebp, ebp
jne short loc_72e630
pop ebp
pop ecx
ret
loc_72e630:
mov eax, dword ptr ds:[unk_c87afc]
push ebx
push esi
mov esi, dword ptr [esp + 014h]
mov ecx, dword ptr [esi + 0Ch]
push edi
sub eax, ecx
push eax
push esi
call near ptr _Z12RwStreamSkipP8RwStreamj
add esp, 8
mov edi, offset unk_c87b00
mov ebx, esi
call near ptr sub_72e220
test eax, eax
jne short loc_72e680
loc_72e65b:
mov esi, offset unk_c87b00
call near ptr dummy_72E360
push offset frameList
call near ptr __rwFrameListDeinitialize
push ebp
call near ptr _Z14RpClumpDestroyP7RpClump
add esp, 8
pop edi
pop esi
pop ebx
xor eax, eax
pop ebp
pop ecx
ret
loc_72e680:
mov ecx, dword ptr ds:[frameList]
mov edx, dword ptr [ecx]
mov dword ptr [ebp + 4], edx
mov eax, dword ptr ds:[unk_c87ae8]
xor edi, edi
test eax, eax
jle short loc_72e6d8
loc_72e696:
lea eax, [esp + 010h]
push eax
push 0
push 014h
push esi
call near ptr _Z17RwStreamFindChunkP8RwStreamjPjS1_
add esp, 010h
test eax, eax
je short loc_72e65b
push offset unk_c87b00
mov ebx, offset frameList
mov eax, esi
call near ptr sub_72e270
add esp, 4
test eax, eax
je short loc_72e65b
push eax
push ebp
call near ptr _Z16RpClumpAddAtomicP7RpClumpP8RpAtomic
mov eax, dword ptr ds:[unk_c87ae8]
add esp, 8
inc edi
cmp edi, eax
jl short loc_72e696
loc_72e6d8:
mov esi, offset unk_c87b00
call near ptr dummy_72E360
push offset frameList
call near ptr __rwFrameListDeinitialize
add esp, 4
pop edi
pop esi
pop ebx
mov eax, ebp
pop ebp
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
