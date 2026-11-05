.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN14COnscreenTimer18SetCounterColourIDEjh
public loc_44cf24
public loc_44cf2b
.text segment byte public use32 'CODE'
_ZN14COnscreenTimer18SetCounterColourIDEjh:
mov dl, byte ptr [esp + 8]
push esi
mov esi, dword ptr [esp + 8]
lea eax, [ecx + 080h]
mov ecx, 4
loc_44cf24:
cmp dword ptr [eax - 040h], esi
jne short loc_44cf2b
mov byte ptr [eax], dl
loc_44cf2b:
add eax, 044h
dec ecx
jne short loc_44cf24
pop esi
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
