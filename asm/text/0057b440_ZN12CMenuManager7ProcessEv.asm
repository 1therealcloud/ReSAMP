.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CMenuManager16ProcessStreamingEh:near
extern _ZN12CMenuManager18ProcessFileActionsEv:near
extern _ZN12CMenuManager18SwitchMenuOnAndOffEv:near
extern _ZN12CMenuManager9UserInputEv:near
extern sub_7305e0:near
extern sub_730740:near
public _ZN12CMenuManager7ProcessEv
public loc_57b474
.text segment byte public use32 'CODE'
_ZN12CMenuManager7ProcessEv:
push esi
mov esi, ecx
mov al, byte ptr [esi + 05Ch]
test al, al
je short loc_57b474
xor eax, eax
mov al, byte ptr [esi + 05Bh]
push eax
call near ptr _ZN12CMenuManager16ProcessStreamingEh
mov ecx, esi
call near ptr _ZN12CMenuManager9UserInputEv
mov ecx, esi
call near ptr _ZN12CMenuManager18ProcessFileActionsEv
push 1
call near ptr sub_730740
push 1
call near ptr sub_7305e0
add esp, 8
loc_57b474:
mov ecx, esi
pop esi
jmp near ptr _ZN12CMenuManager18SwitchMenuOnAndOffEv
db 090h,090h,090h,090h
.text ends
end
