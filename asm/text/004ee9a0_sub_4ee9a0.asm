.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_4ee9a0
.text segment byte public use32 'CODE'
sub_4ee9a0:
mov eax, ecx
xor ecx, ecx
mov dword ptr [eax], 0FFFFFFFFh
mov dword ptr [eax + 4], ecx
mov byte ptr [eax + 0808h], cl
mov byte ptr [eax + 0809h], cl
mov word ptr [eax + 080Ah], cx
mov word ptr [eax + 080Ch], cx
mov dword ptr [eax + 0810h], ecx
mov dword ptr [eax + 0818h], ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
