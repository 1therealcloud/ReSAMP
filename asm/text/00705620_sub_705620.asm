.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z27AtomicDefaultRenderCallBackP8RpAtomic:near
public sub_705620
public loc_705640
public loc_705659
.text segment byte public use32 'CODE'
sub_705620:
push esi
mov esi, dword ptr [esp + 8]
mov eax, offset _Z27AtomicDefaultRenderCallBackP8RpAtomic
test eax, eax
push edi
mov edi, dword ptr [esi + 048h]
mov dword ptr [esi + 048h], offset _Z27AtomicDefaultRenderCallBackP8RpAtomic
jne short loc_705640
mov dword ptr [esi + 048h], offset _Z27AtomicDefaultRenderCallBackP8RpAtomic
loc_705640:
push esi
call near ptr _Z27AtomicDefaultRenderCallBackP8RpAtomic
add esp, 4
test edi, edi
mov dword ptr [esi + 048h], edi
mov eax, esi
jne short loc_705659
mov dword ptr [esi + 048h], offset _Z27AtomicDefaultRenderCallBackP8RpAtomic
loc_705659:
pop edi
pop esi
ret
db 090h,090h,090h,090h
.text ends
end
