.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern TheText:byte
extern _Z26CameraObscuredByWaterLevelv:near
extern _ZN4CHud14SetHelpMessageEPcbbb:near
extern _ZN5CText3GetEPKc:near
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZN7CCamera20TryToStartNewCamModeEi:near
extern aCincam:byte
extern gbCineyCamMessageDisplayed:byte
extern sub_51d770:near
extern unk_8cc471:byte
extern unk_8cc874:byte
extern unk_8ccef4:byte
extern unk_b6ec2d:byte
extern unk_b6ec34:byte
extern unk_b70128:byte
public _ZN7CCamera27ProcessObbeCinemaCameraHeliEv
public loc_526b39
public loc_526b48
public loc_526b74
public loc_526b9a
public loc_526ba1
public loc_526ba7
public loc_526bc0
public loc_526beb
public loc_526bf2
public loc_526bf8
public loc_526c11
public loc_526c45
public loc_526c4a
public loc_526c5a
.text segment byte public use32 'CODE'
_ZN7CCamera27ProcessObbeCinemaCameraHeliEv:
mov al, byte ptr ds:[unk_b6ec2d]
push ebx
push esi
push edi
xor edi, edi
test al, al
mov esi, ecx
mov ebx, 1
jne short loc_526b48
mov al, byte ptr ds:[gbCineyCamMessageDisplayed]
test al, al
mov dword ptr ds:[unk_8ccef4], 0FFFFFFFFh
jle short loc_526b39
mov al, byte ptr [esi + 0CF0h]
test al, al
jne short loc_526b39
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
loc_526b39:
mov al, byte ptr ds:[unk_b6ec2d]
test al, al
mov byte ptr ds:[unk_b6ec34], bl
je short loc_526b74
loc_526b48:
call near ptr _Z26CameraObscuredByWaterLevelv
test al, al
jne short loc_526b74
mov ecx, dword ptr ds:[unk_8ccef4]
mov eax, dword ptr ds:[unk_b70128]
mov edx, dword ptr [ecx*4 + unk_8cc874]
push eax
push edx
mov ecx, esi
call near ptr sub_51d770
test al, al
je near ptr loc_526c45
loc_526b74:
movsx eax, byte ptr ds:[unk_8cc471]
add eax, dword ptr ds:[unk_8ccef4]
cdq
mov ecx, 7
idiv ecx
test edx, edx
mov dword ptr ds:[unk_8ccef4], edx
jge short loc_526b9a
mov edx, 6
jmp short loc_526ba1
loc_526b9a:
cmp edx, 6
jle short loc_526ba7
xor edx, edx
loc_526ba1:
mov dword ptr ds:[unk_8ccef4], edx
loc_526ba7:
mov edx, dword ptr [edx*4 + unk_8cc874]
push edx
mov ecx, esi
call near ptr _ZN7CCamera20TryToStartNewCamModeEi
test al, al
jne near ptr loc_526c5a
mov edi, edi
loc_526bc0:
cmp edi, 7
jg short loc_526c11
movsx eax, byte ptr ds:[unk_8cc471]
add eax, dword ptr ds:[unk_8ccef4]
cdq
mov ecx, 7
idiv ecx
test edx, edx
mov dword ptr ds:[unk_8ccef4], edx
jge short loc_526beb
mov edx, 6
jmp short loc_526bf2
loc_526beb:
cmp edx, 6
jle short loc_526bf8
xor edx, edx
loc_526bf2:
mov dword ptr ds:[unk_8ccef4], edx
loc_526bf8:
mov edx, dword ptr [edx*4 + unk_8cc874]
push edx
mov ecx, esi
inc edi
call near ptr _ZN7CCamera20TryToStartNewCamModeEi
test al, al
je short loc_526bc0
cmp edi, 7
jl short loc_526c5a
loc_526c11:
movzx ecx, byte ptr [esi + 059h]
imul ecx, ecx, 0238h
cmp word ptr [ecx + esi*1 + 0180h], 012h
mov eax, 7
mov dword ptr ds:[unk_8ccef4], eax
je short loc_526c4a
push 01Dh
mov ecx, esi
call near ptr _ZN7CCamera20TryToStartNewCamModeEi
mov edx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr ds:[unk_b70128], edx
loc_526c45:
mov eax, dword ptr ds:[unk_8ccef4]
loc_526c4a:
pop edi
mov dword ptr [esi + 0C34h], eax
pop esi
mov byte ptr ds:[unk_b6ec2d], bl
pop ebx
ret
loc_526c5a:
mov ecx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov edx, dword ptr ds:[unk_8ccef4]
pop edi
mov dword ptr [esi + 0C34h], edx
pop esi
mov byte ptr ds:[unk_b6ec2d], bl
mov dword ptr ds:[unk_b70128], ecx
pop ebx
ret
db 090h,090h,090h,090h
.text ends
end
