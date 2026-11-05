.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12FxSystemBP_c17FreePrtFromSystemEP10FxSystem_c:near
extern _ZN6List_c11GetNumItemsEv:near
extern _ZN6List_c13GetItemOffsetEhi:near
extern _rand:near
public _ZN11FxManager_c14FreeUpParticleEv
public loc_4a9405
.text segment byte public use32 'CODE'
_ZN11FxManager_c14FreeUpParticleEv:
push esi
push edi
lea edi, [ecx + 0Ch]
loc_4a9405:
mov ecx, edi
call near ptr _ZN6List_c11GetNumItemsEv
mov esi, eax
call near ptr _rand
cdq
idiv esi
mov ecx, edi
push edx
push 1
call near ptr _ZN6List_c13GetItemOffsetEhi
test byte ptr [eax + 062h], 020h
jne short loc_4a9405
mov ecx, dword ptr [eax + 8]
push eax
call near ptr _ZN12FxSystemBP_c17FreePrtFromSystemEP10FxSystem_c
test al, al
je short loc_4a9405
pop edi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
