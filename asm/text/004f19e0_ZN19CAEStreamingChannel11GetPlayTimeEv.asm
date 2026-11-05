.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN15CAEAudioUtility28GetCurrentTimeInMillisecondsEv:near
extern _ZN19CAEStreamingChannel14UpdatePlayTimeEv:near
public _ZN19CAEStreamingChannel11GetPlayTimeEv
public loc_4f19f6
public loc_4f1a27
public loc_4f1a2c
.text segment byte public use32 'CODE'
_ZN19CAEStreamingChannel11GetPlayTimeEv:
sub esp, 8
push esi
mov esi, ecx
mov eax, dword ptr [esi + 060074h]
cmp eax, -1
je short loc_4f19f6
cmp eax, -3
jne short loc_4f1a27
loc_4f19f6:
call near ptr _ZN15CAEAudioUtility28GetCurrentTimeInMillisecondsEv
sub eax, dword ptr [esi + 060088h]
sbb edx, dword ptr [esi + 06008Ch]
mov dword ptr [esp + 8], edx
jne short loc_4f1a2c
cmp eax, 03E8h
jae short loc_4f1a2c
call near ptr _ZN15CAEAudioUtility28GetCurrentTimeInMillisecondsEv
mov ecx, dword ptr [esi + 06007Ch]
sub ecx, dword ptr [esi + 060088h]
add eax, ecx
loc_4f1a27:
pop esi
add esp, 8
ret
loc_4f1a2c:
mov ecx, esi
pop esi
add esp, 8
jmp near ptr _ZN19CAEStreamingChannel14UpdatePlayTimeEv
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
