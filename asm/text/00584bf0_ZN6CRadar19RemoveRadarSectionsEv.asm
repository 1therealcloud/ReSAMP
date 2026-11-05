.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CStreaming11RemoveModelEi:near
extern gRadarTextures:byte
extern unk_ba84a4:byte
extern unk_ba84a8:byte
public _ZN6CRadar19RemoveRadarSectionsEv
public loc_584c00
public loc_584c04
public loc_584c32
.text segment byte public use32 'CODE'
_ZN6CRadar19RemoveRadarSectionsEv:
push ebx
push esi
push edi
mov ebx, offset gRadarTextures
jmp short loc_584c00
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_584c00:
xor esi, esi
mov edi, ebx
loc_584c04:
cmp ebx, offset gRadarTextures
jl short loc_584c32
cmp ebx, offset unk_ba84a4
jg short loc_584c32
test esi, esi
jl short loc_584c32
cmp esi, 0Bh
jg short loc_584c32
mov eax, dword ptr [edi]
cmp eax, -1
je short loc_584c32
add eax, 04E20h
push eax
call near ptr _ZN10CStreaming11RemoveModelEi
add esp, 4
loc_584c32:
inc esi
add edi, 030h
cmp esi, 0Ch
jl short loc_584c04
add ebx, 4
cmp ebx, offset unk_ba84a8
jl short loc_584c00
pop edi
pop esi
pop ebx
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
