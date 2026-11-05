.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN5CFire22CreateFxSysForStrengthEP5RwV3dP11RwMatrixTag:near
public sub_539d50
public loc_539d60
public loc_539d79
.text segment byte public use32 'CODE'
sub_539d50:
push esi
push edi
mov esi, ecx
mov edi, 03Ch
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_539d60:
test byte ptr [esi], 1
je short loc_539d79
mov ecx, dword ptr [esi + 024h]
test ecx, ecx
lea eax, [esi + 4]
jne short loc_539d79
push 0
push eax
mov ecx, esi
call near ptr _ZN5CFire22CreateFxSysForStrengthEP5RwV3dP11RwMatrixTag
loc_539d79:
add esi, 028h
dec edi
jne short loc_539d60
pop edi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
