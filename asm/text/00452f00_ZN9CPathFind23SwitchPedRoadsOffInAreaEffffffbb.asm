.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN9CPathFind20SwitchRoadsOffInAreaEffffffbbb:near
public _ZN9CPathFind23SwitchPedRoadsOffInAreaEffffffbb
.text segment byte public use32 'CODE'
_ZN9CPathFind23SwitchPedRoadsOffInAreaEffffffbb:
mov eax, dword ptr [esp + 020h]
mov edx, dword ptr [esp + 01Ch]
push eax
mov eax, dword ptr [esp + 01Ch]
push 0
push edx
mov edx, dword ptr [esp + 020h]
push eax
mov eax, dword ptr [esp + 020h]
push edx
mov edx, dword ptr [esp + 020h]
push eax
mov eax, dword ptr [esp + 020h]
push edx
mov edx, dword ptr [esp + 020h]
push eax
push edx
call near ptr _ZN9CPathFind20SwitchRoadsOffInAreaEffffffbbb
ret 020h
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
