.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern TheText:byte
extern _ZN4CHud14SetHelpMessageEPcbbb:near
extern _ZN5CText3GetEPKc:near
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZN7CCamera20TryToStartNewCamModeEi:near
extern aCincam:byte
extern gbCineyCamMessageDisplayed:byte
extern sub_51d770:near
extern unk_8cc471:byte
extern unk_8cc858:byte
extern unk_8cc870:byte
extern unk_8ccef0:byte
extern unk_b6ec2d:byte
extern unk_b6ec34:byte
extern unk_b70124:byte
public _ZN7CCamera28ProcessObbeCinemaCameraTrainEv
public loc_5269a9
public loc_5269b8
public loc_5269db
public loc_526a01
public loc_526a08
public loc_526a0e
public loc_526a21
public loc_526a4c
public loc_526a53
public loc_526a59
public loc_526a6d
public loc_526aaa
public loc_526abf
.text segment byte public use32 'CODE'
_ZN7CCamera28ProcessObbeCinemaCameraTrainEv:
mov al, byte ptr ds:[unk_b6ec2d]
push ebx
push esi
push edi
xor edi, edi
test al, al
mov esi, ecx
mov ebx, 1
jne short loc_5269b8
mov al, byte ptr ds:[gbCineyCamMessageDisplayed]
test al, al
mov dword ptr ds:[unk_8ccef0], 0FFFFFFFFh
jle short loc_5269a9
mov al, byte ptr [esi + 0CF0h]
test al, al
jne short loc_5269a9
mov al, byte ptr ds:[gbCineyCamMessageDisplayed]
push edi
push edi
push ebx
dec al
push offset aCincam
mov ecx, offset TheText
mov byte ptr ds:[gbCineyCamMessageDisplayed], al
call near ptr _ZN5CText3GetEPKc
push eax
call near ptr _ZN4CHud14SetHelpMessageEPcbbb
add esp, 010h
loc_5269a9:
mov al, byte ptr ds:[unk_b6ec2d]
test al, al
mov byte ptr ds:[unk_b6ec34], bl
je short loc_5269db
loc_5269b8:
mov ecx, dword ptr ds:[unk_8ccef0]
mov eax, dword ptr ds:[unk_b70124]
mov edx, dword ptr [ecx*4 + unk_8cc858]
push eax
push edx
mov ecx, esi
call near ptr sub_51d770
test al, al
je near ptr loc_526abf
loc_5269db:
movsx eax, byte ptr ds:[unk_8cc471]
add eax, dword ptr ds:[unk_8ccef0]
cdq
mov ecx, 6
idiv ecx
test edx, edx
mov dword ptr ds:[unk_8ccef0], edx
jge short loc_526a01
mov edx, 5
jmp short loc_526a08
loc_526a01:
cmp edx, 5
jle short loc_526a0e
xor edx, edx
loc_526a08:
mov dword ptr ds:[unk_8ccef0], edx
loc_526a0e:
mov edx, dword ptr [edx*4 + unk_8cc858]
push edx
mov ecx, esi
call near ptr _ZN7CCamera20TryToStartNewCamModeEi
test al, al
jne short loc_526a6d
loc_526a21:
cmp edi, 6
jg short loc_526a6d
movsx eax, byte ptr ds:[unk_8cc471]
add eax, dword ptr ds:[unk_8ccef0]
cdq
mov ecx, 6
idiv ecx
test edx, edx
mov dword ptr ds:[unk_8ccef0], edx
jge short loc_526a4c
mov edx, 5
jmp short loc_526a53
loc_526a4c:
cmp edx, 5
jle short loc_526a59
xor edx, edx
loc_526a53:
mov dword ptr ds:[unk_8ccef0], edx
loc_526a59:
mov edx, dword ptr [edx*4 + unk_8cc858]
push edx
mov ecx, esi
inc edi
call near ptr _ZN7CCamera20TryToStartNewCamModeEi
test al, al
je short loc_526a21
loc_526a6d:
cmp edi, 6
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr ds:[unk_b70124], eax
jl short loc_526aaa
mov ecx, dword ptr ds:[unk_8cc870]
push ecx
mov ecx, esi
mov dword ptr ds:[unk_8ccef0], 6
call near ptr _ZN7CCamera20TryToStartNewCamModeEi
mov edx, dword ptr ds:[unk_8ccef0]
pop edi
mov dword ptr [esi + 0C34h], edx
pop esi
mov byte ptr ds:[unk_b6ec2d], bl
pop ebx
ret
loc_526aaa:
mov eax, dword ptr ds:[unk_8ccef0]
pop edi
mov dword ptr [esi + 0C34h], eax
pop esi
mov byte ptr ds:[unk_b6ec2d], bl
pop ebx
ret
loc_526abf:
mov ecx, dword ptr ds:[unk_8ccef0]
pop edi
mov dword ptr [esi + 0C34h], ecx
pop esi
mov byte ptr ds:[unk_b6ec2d], bl
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
