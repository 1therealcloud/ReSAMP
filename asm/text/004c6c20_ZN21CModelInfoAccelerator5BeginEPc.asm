.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN21CModelInfoAccelerator18GetModelInfoIdFileEv:near
public _ZN21CModelInfoAccelerator5BeginEPc
public loc_4c6c30
public loc_4c6c47
.text segment byte public use32 'CODE'
_ZN21CModelInfoAccelerator5BeginEPc:
mov eax, dword ptr [esp + 4]
push esi
lea esi, [ecx + 6]
sub esi, eax
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_4c6c30:
mov dl, byte ptr [eax]
mov byte ptr [esi + eax*1], dl
inc eax
test dl, dl
jne short loc_4c6c30
mov al, byte ptr [ecx + 01Ah]
test al, al
pop esi
jne short loc_4c6c47
call near ptr _ZN21CModelInfoAccelerator18GetModelInfoIdFileEv
loc_4c6c47:
ret 4
db 090h,090h,090h,090h,090h,090h
.text ends
end
