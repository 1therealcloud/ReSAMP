.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN8CAESound18StopSoundAndForgetEv:near
public _ZN23CAECollisionAudioEntity5ResetEv
public loc_4da333
public loc_4da345
public loc_4da35e
.text segment byte public use32 'CODE'
_ZN23CAECollisionAudioEntity5ResetEv:
push ebx
push ebp
push esi
push edi
mov edi, ecx
lea esi, [edi + 020Ch]
mov ebp, 012Ch
xor ebx, ebx
loc_4da333:
cmp byte ptr [esi + 0Ch], 2
jne short loc_4da35e
mov ecx, dword ptr [esi + 4]
cmp ecx, ebx
je short loc_4da345
call near ptr _ZN8CAESound18StopSoundAndForgetEv
loc_4da345:
mov dword ptr [esi - 4], ebx
mov dword ptr [esi], ebx
mov byte ptr [esi + 0Dh], 0C3h
mov byte ptr [esi + 0Eh], 0C3h
mov dword ptr [esi + 4], ebx
mov byte ptr [esi + 0Ch], bl
dec dword ptr [edi + 0204h]
loc_4da35e:
add esi, 014h
dec ebp
jne short loc_4da333
pop edi
pop esi
pop ebp
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
