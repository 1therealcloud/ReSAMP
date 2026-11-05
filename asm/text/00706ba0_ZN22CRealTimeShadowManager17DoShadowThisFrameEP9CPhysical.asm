.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN22CRealTimeShadowManager17GetRealTimeShadowEP9CPhysical:near
extern _ZN4Fx_c12GetFxQualityEv:near
extern g_fx:byte
public _ZN22CRealTimeShadowManager17DoShadowThisFrameEP9CPhysical
public loc_706bbf
public loc_706be1
public loc_706bf5
public loc_706bfd
.text segment byte public use32 'CODE'
_ZN22CRealTimeShadowManager17DoShadowThisFrameEP9CPhysical:
push ebx
push esi
mov esi, dword ptr [esp + 0Ch]
mov al, byte ptr [esi + 036h]
and al, 7
xor bl, bl
cmp al, 3
push edi
mov edi, ecx
jne short loc_706bbf
mov eax, dword ptr [esi + 0598h]
test eax, eax
sete bl
loc_706bbf:
mov ecx, offset g_fx
call near ptr _ZN4Fx_c12GetFxQualityEv
cmp eax, 3
je short loc_706be1
mov ecx, offset g_fx
call near ptr _ZN4Fx_c12GetFxQualityEv
cmp eax, 2
jne short loc_706bfd
test bl, bl
je short loc_706bfd
loc_706be1:
mov eax, dword ptr [esi + 0134h]
test eax, eax
je short loc_706bf5
pop edi
pop esi
mov byte ptr [eax + 4], 1
pop ebx
ret 4
loc_706bf5:
push esi
mov ecx, edi
call near ptr _ZN22CRealTimeShadowManager17GetRealTimeShadowEP9CPhysical
loc_706bfd:
pop edi
pop esi
pop ebx
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
