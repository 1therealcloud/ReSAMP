.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _RxPipelineNodeSendConfigMsg
public loc_8055e7
public loc_8055ea
.text segment byte public use32 'CODE'
_RxPipelineNodeSendConfigMsg:
mov ecx, dword ptr [esp + 4]
test ecx, ecx
je short loc_8055ea
mov eax, dword ptr [ecx]
mov eax, dword ptr [eax + 01Ch]
test eax, eax
je short loc_8055e7
mov dword ptr [esp + 4], ecx
jmp eax
loc_8055e7:
xor eax, eax
ret
loc_8055ea:
or eax, 0FFFFFFFFh
ret
db 090h,090h
.text ends
end
