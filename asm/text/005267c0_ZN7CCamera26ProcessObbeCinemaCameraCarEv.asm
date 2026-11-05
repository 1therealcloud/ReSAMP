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
extern unk_8cc828:byte
extern unk_8cc854:byte
extern unk_8cceec:byte
extern unk_b6ec2d:byte
extern unk_b6ec34:byte
extern unk_b70120:byte
public _ZN7CCamera26ProcessObbeCinemaCameraCarEv
public loc_526819
public loc_526828
public loc_52684b
public loc_526871
public loc_526878
public loc_52687e
public loc_526891
public loc_5268bc
public loc_5268c3
public loc_5268c9
public loc_5268dd
public loc_52691a
public loc_52692f
.text segment byte public use32 'CODE'
_ZN7CCamera26ProcessObbeCinemaCameraCarEv:
mov al, byte ptr ds:[unk_b6ec2d]
push ebx
push esi
push edi
xor edi, edi
test al, al
mov esi, ecx
mov ebx, 1
jne short loc_526828
mov al, byte ptr ds:[gbCineyCamMessageDisplayed]
test al, al
mov dword ptr ds:[unk_8cceec], 0FFFFFFFFh
jle short loc_526819
mov al, byte ptr [esi + 0CF0h]
test al, al
jne short loc_526819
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
loc_526819:
mov al, byte ptr ds:[unk_b6ec2d]
test al, al
mov byte ptr ds:[unk_b6ec34], bl
je short loc_52684b
loc_526828:
mov ecx, dword ptr ds:[unk_8cceec]
mov eax, dword ptr ds:[unk_b70120]
mov edx, dword ptr [ecx*4 + unk_8cc828]
push eax
push edx
mov ecx, esi
call near ptr sub_51d770
test al, al
je near ptr loc_52692f
loc_52684b:
movsx eax, byte ptr ds:[unk_8cc471]
add eax, dword ptr ds:[unk_8cceec]
cdq
mov ecx, 0Bh
idiv ecx
test edx, edx
mov dword ptr ds:[unk_8cceec], edx
jge short loc_526871
mov edx, 0Ah
jmp short loc_526878
loc_526871:
cmp edx, 0Ah
jle short loc_52687e
xor edx, edx
loc_526878:
mov dword ptr ds:[unk_8cceec], edx
loc_52687e:
mov edx, dword ptr [edx*4 + unk_8cc828]
push edx
mov ecx, esi
call near ptr _ZN7CCamera20TryToStartNewCamModeEi
test al, al
jne short loc_5268dd
loc_526891:
cmp edi, 0Bh
jg short loc_5268dd
movsx eax, byte ptr ds:[unk_8cc471]
add eax, dword ptr ds:[unk_8cceec]
cdq
mov ecx, 0Bh
idiv ecx
test edx, edx
mov dword ptr ds:[unk_8cceec], edx
jge short loc_5268bc
mov edx, 0Ah
jmp short loc_5268c3
loc_5268bc:
cmp edx, 0Ah
jle short loc_5268c9
xor edx, edx
loc_5268c3:
mov dword ptr ds:[unk_8cceec], edx
loc_5268c9:
mov edx, dword ptr [edx*4 + unk_8cc828]
push edx
mov ecx, esi
inc edi
call near ptr _ZN7CCamera20TryToStartNewCamModeEi
test al, al
je short loc_526891
loc_5268dd:
cmp edi, 0Bh
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr ds:[unk_b70120], eax
jl short loc_52691a
mov ecx, dword ptr ds:[unk_8cc854]
push ecx
mov ecx, esi
mov dword ptr ds:[unk_8cceec], 0Bh
call near ptr _ZN7CCamera20TryToStartNewCamModeEi
mov edx, dword ptr ds:[unk_8cceec]
pop edi
mov dword ptr [esi + 0C34h], edx
pop esi
mov byte ptr ds:[unk_b6ec2d], bl
pop ebx
ret
loc_52691a:
mov eax, dword ptr ds:[unk_8cceec]
pop edi
mov dword ptr [esi + 0C34h], eax
pop esi
mov byte ptr ds:[unk_b6ec2d], bl
pop ebx
ret
loc_52692f:
mov ecx, dword ptr ds:[unk_8cceec]
pop edi
mov dword ptr [esi + 0C34h], ecx
pop esi
mov byte ptr ds:[unk_b6ec2d], bl
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
