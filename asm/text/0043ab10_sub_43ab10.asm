.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z13FindPlayerPedi:near
extern _ZN16IKChainManager_c11AbortLookAtEP4CPedi:near
extern _ZN16IKChainManager_c9IsLookingEP4CPed:near
extern _ZN4CPed15EnablePedSpeechEv:near
extern g_ikChainMan:byte
extern sub_4e3960:near
extern unk_9691c0:byte
extern unk_969a20:byte
public sub_43ab10
public loc_43ab3b
public loc_43ab5a
public loc_43ab88
.text segment byte public use32 'CODE'
sub_43ab10:
push esi
push -1
call near ptr _Z13FindPlayerPedi
add esp, 4
mov esi, eax
mov dword ptr ds:[unk_969a20], 0
call near ptr sub_4e3960
mov ecx, dword ptr ds:[unk_9691c0]
test ecx, ecx
je short loc_43ab3b
call near ptr _ZN4CPed15EnablePedSpeechEv
loc_43ab3b:
push esi
mov ecx, offset g_ikChainMan
call near ptr _ZN16IKChainManager_c9IsLookingEP4CPed
test al, al
je short loc_43ab5a
push 0FAh
push esi
mov ecx, offset g_ikChainMan
call near ptr _ZN16IKChainManager_c11AbortLookAtEP4CPedi
loc_43ab5a:
mov eax, dword ptr ds:[unk_9691c0]
test eax, eax
pop esi
je short loc_43ab88
push eax
mov ecx, offset g_ikChainMan
call near ptr _ZN16IKChainManager_c9IsLookingEP4CPed
test al, al
je short loc_43ab88
mov eax, dword ptr ds:[unk_9691c0]
push 0FAh
push eax
mov ecx, offset g_ikChainMan
call near ptr _ZN16IKChainManager_c11AbortLookAtEP4CPedi
loc_43ab88:
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
