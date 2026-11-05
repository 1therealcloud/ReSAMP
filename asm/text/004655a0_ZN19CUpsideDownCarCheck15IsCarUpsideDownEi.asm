.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN19CUpsideDownCarCheck15IsCarUpsideDownEPK8CVehicle:near
extern _ZN6CPools15ms_pVehiclePoolE:byte
public _ZN19CUpsideDownCarCheck15IsCarUpsideDownEi
public loc_4655ce
.text segment byte public use32 'CODE'
_ZN19CUpsideDownCarCheck15IsCarUpsideDownEi:
mov edx, dword ptr [esp + 4]
push esi
mov esi, dword ptr ds:[_ZN6CPools15ms_pVehiclePoolE]
mov eax, edx
push edi
mov edi, dword ptr [esi + 4]
sar eax, 8
cmp byte ptr [eax + edi*1], dl
jne short loc_4655ce
mov edx, dword ptr [esi]
imul eax, eax, 0A18h
pop edi
pop esi
add eax, edx
mov dword ptr [esp + 4], eax
jmp near ptr _ZN19CUpsideDownCarCheck15IsCarUpsideDownEPK8CVehicle
loc_4655ce:
pop edi
pop esi
xor eax, eax
mov dword ptr [esp + 4], eax
jmp near ptr _ZN19CUpsideDownCarCheck15IsCarUpsideDownEPK8CVehicle
db 090h,090h,090h,090h,090h
.text ends
end
