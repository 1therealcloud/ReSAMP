.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CPickup14ProcessGunShotEP7CVectorS1_:near
extern _ZN8CPickups8aPickUpsE:byte
extern unk_97d640:byte
public _ZN8CPickups25DetonateMinesHitByGunShotEP7CVectorS1_
public loc_4590d0
public loc_4590df
.text segment byte public use32 'CODE'
_ZN8CPickups25DetonateMinesHitByGunShotEP7CVectorS1_:
push ebp
mov ebp, dword ptr [esp + 8]
push esi
push edi
mov edi, dword ptr [esp + 014h]
mov esi, offset _ZN8CPickups8aPickUpsE
loc_4590d0:
cmp byte ptr [esi + 01Ch], 0Ch
jne short loc_4590df
push edi
push ebp
mov ecx, esi
call near ptr _ZN7CPickup14ProcessGunShotEP7CVectorS1_
loc_4590df:
add esi, 020h
cmp esi, offset unk_97d640
jl short loc_4590d0
pop edi
pop esi
pop ebp
ret
db 090h,090h
.text ends
end
