.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN19CGenericGameStorage23_LoadDataFromWorkBufferEPvi:near
extern unk_8e4cc6:byte
extern unk_9654b6:byte
public _ZN10CStreaming4LoadEv
public loc_5d29e7
public loc_5d2a07
.text segment byte public use32 'CODE'
_ZN10CStreaming4LoadEv:
push ecx
push esi
mov esi, offset unk_8e4cc6
loc_5d29e7:
lea eax, [esp + 7]
push 1
push eax
call near ptr _ZN19CGenericGameStorage23_LoadDataFromWorkBufferEPvi
mov al, byte ptr [esi + 0Ah]
add esp, 8
cmp al, 1
jne short loc_5d2a07
mov al, byte ptr [esp + 7]
cmp al, 0FFh
je short loc_5d2a07
or byte ptr [esi], al
loc_5d2a07:
add esi, 014h
cmp esi, offset unk_9654b6
jl short loc_5d29e7
mov al, 1
pop esi
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
