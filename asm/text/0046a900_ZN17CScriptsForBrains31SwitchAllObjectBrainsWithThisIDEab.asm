.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN17CScriptsForBrains31SwitchAllObjectBrainsWithThisIDEab
public loc_46a915
public loc_46a91c
public loc_46a922
.text segment byte public use32 'CODE'
_ZN17CScriptsForBrains31SwitchAllObjectBrainsWithThisIDEab:
push ebx
mov bl, byte ptr [esp + 8]
test bl, bl
jl short loc_46a922
mov dl, byte ptr [esp + 0Ch]
lea eax, [ecx + 4]
mov ecx, 046h
loc_46a915:
cmp byte ptr [eax - 1], bl
jne short loc_46a91c
mov byte ptr [eax], dl
loc_46a91c:
add eax, 014h
dec ecx
jne short loc_46a915
loc_46a922:
pop ebx
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
