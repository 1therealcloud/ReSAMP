.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN9CPathFind26ThisNodeHasToBeSwitchedOffEP9CPathNode
public loc_44d3f7
.text segment byte public use32 'CODE'
_ZN9CPathFind26ThisNodeHasToBeSwitchedOffEP9CPathNode:
mov eax, dword ptr [esp + 4]
mov al, byte ptr [eax + 01Ah]
shr al, 4
cmp al, 1
je short loc_44d3f7
cmp al, 2
je short loc_44d3f7
mov al, 1
ret 4
loc_44d3f7:
xor al, al
ret 4
db 090h,090h,090h,090h
.text ends
end
