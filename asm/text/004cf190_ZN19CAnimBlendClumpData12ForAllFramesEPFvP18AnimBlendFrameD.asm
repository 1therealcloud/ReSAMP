.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN19CAnimBlendClumpData12ForAllFramesEPFvP18AnimBlendFrameDataPvES2_
public loc_4cf1a5
public loc_4cf1c0
.text segment byte public use32 'CODE'
_ZN19CAnimBlendClumpData12ForAllFramesEPFvP18AnimBlendFrameDataPvES2_:
push esi
mov esi, ecx
mov eax, dword ptr [esi + 8]
push edi
xor edi, edi
test eax, eax
jle short loc_4cf1c0
push ebx
push ebp
mov ebp, dword ptr [esp + 018h]
xor ebx, ebx
loc_4cf1a5:
mov eax, dword ptr [esi + 010h]
add eax, ebx
push ebp
push eax
call dword ptr [esp + 01Ch]
mov eax, dword ptr [esi + 8]
add esp, 8
inc edi
add ebx, 018h
cmp edi, eax
jl short loc_4cf1a5
pop ebp
pop ebx
loc_4cf1c0:
pop edi
pop esi
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
