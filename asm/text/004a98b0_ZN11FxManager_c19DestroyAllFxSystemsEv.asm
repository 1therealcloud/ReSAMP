.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11FxManager_c15DestroyFxSystemEP10FxSystem_c:near
public _ZN11FxManager_c19DestroyAllFxSystemsEv
public loc_4a98c0
public loc_4a98d2
.text segment byte public use32 'CODE'
_ZN11FxManager_c19DestroyAllFxSystemsEv:
push edi
mov edi, ecx
mov eax, dword ptr [edi + 0Ch]
test eax, eax
je short loc_4a98d2
push esi
jmp short loc_4a98c0
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_4a98c0:
mov esi, dword ptr [eax + 4]
push eax
mov ecx, edi
call near ptr _ZN11FxManager_c15DestroyFxSystemEP10FxSystem_c
test esi, esi
mov eax, esi
jne short loc_4a98c0
pop esi
loc_4a98d2:
pop edi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
