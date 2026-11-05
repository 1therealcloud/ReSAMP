.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _IsForeground:near
extern _ZN15CAEAudioChannel15IsBufferPlayingEv:near
extern _ZN15CAEAudioUtility28GetCurrentTimeInMillisecondsEv:near
extern _ZN15CAEStreamThread7ServiceEv:near
extern __imp__Sleep@4:byte
extern sub_4f2170:near
public _ZN15CAEStreamThread8MainLoopEPv
public loc_4f15e1
public loc_4f160b
public loc_4f1639
public loc_4f1658
public loc_4f165d
public loc_4f1672
.text segment byte public use32 'CODE'
_ZN15CAEStreamThread8MainLoopEPv:
push ecx
push ebx
push edi
mov edi, dword ptr [esp + 010h]
mov al, byte ptr [edi + 011h]
test al, al
mov bl, 1
mov byte ptr [esp + 0Bh], 0
je near ptr loc_4f1672
push ebp
mov ebp, dword ptr ds:[__imp__Sleep@4]
push esi
loc_4f15e1:
call near ptr _IsForeground
test al, al
mov byte ptr [esp + 018h], al
je short loc_4f1639
test bl, bl
jne short loc_4f160b
mov al, byte ptr [esp + 013h]
test al, al
je short loc_4f160b
mov ecx, dword ptr [edi + 8]
mov eax, dword ptr [ecx]
push 03F800000h
push 0
push 0
call dword ptr [eax + 014h]
loc_4f160b:
call near ptr _ZN15CAEAudioUtility28GetCurrentTimeInMillisecondsEv
mov ecx, edi
mov esi, eax
call near ptr _ZN15CAEStreamThread7ServiceEv
mov ecx, dword ptr [edi + 8]
mov edx, dword ptr [ecx]
call dword ptr [edx + 4]
call near ptr _ZN15CAEAudioUtility28GetCurrentTimeInMillisecondsEv
mov ecx, eax
sub ecx, esi
cmp ecx, 5
jae short loc_4f165d
sub esi, eax
add esi, 5
push esi
call ebp
jmp short loc_4f165d
loc_4f1639:
test bl, bl
je short loc_4f165d
mov ecx, dword ptr [edi + 8]
call near ptr _ZN15CAEAudioChannel15IsBufferPlayingEv
test al, al
je short loc_4f1658
mov ecx, dword ptr [edi + 8]
call near ptr sub_4f2170
mov byte ptr [esp + 013h], 1
jmp short loc_4f165d
loc_4f1658:
mov byte ptr [esp + 013h], 0
loc_4f165d:
mov bl, byte ptr [esp + 018h]
push 064h
call ebp
mov al, byte ptr [edi + 011h]
test al, al
jne near ptr loc_4f15e1
pop esi
pop ebp
loc_4f1672:
pop edi
xor eax, eax
pop ebx
pop ecx
ret 4
db 090h,090h,090h,090h,090h,090h
.text ends
end
