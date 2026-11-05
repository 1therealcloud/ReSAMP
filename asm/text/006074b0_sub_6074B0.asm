.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CPools23ms_pPedIntelligencePoolE:byte
extern _sub_602A90:near
public _sub_6074B0
.text segment byte public use32 'CODE'
_sub_6074B0:
mov eax, dword ptr [esp + 8]
mov ecx, dword ptr ds:[_ZN6CPools23ms_pPedIntelligencePoolE]
mov edx, dword ptr [ecx]
push esi
mov esi, eax
sar esi, 8
imul esi, esi, 0294h
push eax
add esi, edx
call near ptr _sub_602A90
mov eax, esi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
