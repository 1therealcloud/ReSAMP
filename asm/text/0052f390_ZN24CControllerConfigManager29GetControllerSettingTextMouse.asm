.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern TheText:byte
extern _ZN5CText3GetEPKc:near
extern aFec_msl:byte
extern aFec_msm:byte
extern aFec_msr:byte
extern aFec_mwb:byte
extern aFec_mwf:byte
extern aFec_mxo:byte
extern aFec_mxt:byte
public _ZN24CControllerConfigManager29GetControllerSettingTextMouseE18e_ControllerAction
public loc_52f3b0
public loc_52f3c2
public loc_52f3d4
public loc_52f3e6
public loc_52f3f8
public loc_52f40a
public loc_52f41c
public loc_52f42e
public loc_52f434
.text segment byte public use32 'CODE'
_ZN24CControllerConfigManager29GetControllerSettingTextMouseE18e_ControllerAction:
mov eax, dword ptr [esp + 4]
add eax, 05Ch
shl eax, 5
mov ecx, dword ptr [eax + ecx*1]
lea eax, [ecx - 1]
cmp eax, 6
db 0Fh,087h,085h,00h,00h,00h ; ja 0x52f42e
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x52f434]
dd offset loc_52f434
loc_52f3b0:
mov dword ptr [esp + 4], offset aFec_msl
mov ecx, offset TheText
jmp near ptr _ZN5CText3GetEPKc
loc_52f3c2:
mov dword ptr [esp + 4], offset aFec_msm
mov ecx, offset TheText
jmp near ptr _ZN5CText3GetEPKc
loc_52f3d4:
mov dword ptr [esp + 4], offset aFec_msr
mov ecx, offset TheText
jmp near ptr _ZN5CText3GetEPKc
loc_52f3e6:
mov dword ptr [esp + 4], offset aFec_mwf
mov ecx, offset TheText
jmp near ptr _ZN5CText3GetEPKc
loc_52f3f8:
mov dword ptr [esp + 4], offset aFec_mwb
mov ecx, offset TheText
jmp near ptr _ZN5CText3GetEPKc
loc_52f40a:
mov dword ptr [esp + 4], offset aFec_mxo
mov ecx, offset TheText
jmp near ptr _ZN5CText3GetEPKc
loc_52f41c:
mov dword ptr [esp + 4], offset aFec_mxt
mov ecx, offset TheText
jmp near ptr _ZN5CText3GetEPKc
loc_52f42e:
xor eax, eax
ret 4
nop
loc_52f434:
dd offset loc_52f3b0
dd offset loc_52f3c2
dd offset loc_52f3d4
dd offset loc_52f3e6
dd offset loc_52f3f8
dd offset loc_52f40a
dd offset loc_52f41c
.text ends
end
