.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN5CGame8currAreaE:byte
extern _ZNK9CPhysical18GetLightingFromColEb:near
public _ZNK9CPhysical16GetLightingTotalEv
public loc_544887
public loc_54488c
.text segment byte public use32 'CODE'
_ZNK9CPhysical16GetLightingTotalEv:
push ecx
push esi
mov esi, ecx
mov al, byte ptr [esi + 02Fh]
test al, al
mov byte ptr [esp + 4], 0
jne short loc_544887
mov al, byte ptr [esi + 036h]
and al, 7
cmp al, 3
jne short loc_54488c
mov eax, dword ptr [esi + 0480h]
test eax, eax
je short loc_54488c
mov ecx, dword ptr ds:[_ZN5CGame8currAreaE]
test ecx, ecx
jne short loc_544887
mov cl, byte ptr [eax + 086h]
test cl, cl
je short loc_54488c
loc_544887:
mov byte ptr [esp + 4], 1
loc_54488c:
mov ecx, dword ptr [esp + 4]
push ecx
mov ecx, esi
call near ptr _ZNK9CPhysical18GetLightingFromColEb
fadd dword ptr [esi + 0130h]
pop esi
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
