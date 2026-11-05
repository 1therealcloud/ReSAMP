.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN24CControllerConfigManager13GetActionTypeE18e_ControllerAction
public loc_52f307
public loc_52f30f
public loc_52f317
public loc_52f31f
public loc_52f327
public loc_52f32f
public loc_52f338
public loc_52f350
.text segment byte public use32 'CODE'
_ZN24CControllerConfigManager13GetActionTypeE18e_ControllerAction:
mov eax, dword ptr [esp + 4]
cmp eax, 039h
db 077h,036h ; ja 0x52f32f
db 0Fh,0B6h,080h ; movzx eax, byte ptr [eax + 0x52f350]
dd offset loc_52f350
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x52f338]
dd offset loc_52f338
loc_52f307:
mov eax, 4
ret 4
loc_52f30f:
mov eax, 1
ret 4
loc_52f317:
mov eax, 2
ret 4
loc_52f31f:
mov eax, 3
ret 4
loc_52f327:
mov eax, 5
ret 4
loc_52f32f:
mov eax, 6
ret 4
nop
loc_52f338:
dd offset loc_52f327
dd offset loc_52f30f
dd offset loc_52f31f
dd offset loc_52f307
dd offset loc_52f317
dd offset loc_52f32f
loc_52f350:
db 00h,00h,01h,01h,00h,00h,00h,00h,00h,00h,02h,03h,01h,01h,01h,01h
db 01h,01h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h
db 00h,00h,04h,04h,04h,04h,04h,04h,04h,04h,01h,01h,01h,00h,03h,01h
db 01h,01h,01h,00h,00h,05h,03h,03h,03h,03h,090h,090h,090h,090h,090h,090h
.text ends
end
