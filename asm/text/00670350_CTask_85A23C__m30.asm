.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern __ftol2:near
extern _rand:near
extern sub_66b4f0:near
extern unk_858b14:byte
extern unk_870110:byte
public CTask_85A23C__m30
public loc_6703a5
public loc_6703b9
public loc_6703f5
.text segment byte public use32 'CODE'
CTask_85A23C__m30:
push ecx
push esi
mov esi, ecx
mov al, byte ptr [esi + 030h]
test al, al
jne short loc_6703a5
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
push edi
mov dword ptr [esi + 028h], eax
mov dword ptr [esi + 02Ch], 032h
mov byte ptr [esi + 030h], 1
mov edi, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
call near ptr _rand
and eax, 0FFFFh
mov dword ptr [esp + 8], eax
fild dword ptr [esp + 8]
fmul dword ptr ds:[unk_858b14]
fmul dword ptr ds:[unk_870110]
call near ptr __ftol2
sub edi, eax
mov dword ptr [esi + 034h], edi
mov al, byte ptr [esi + 030h]
test al, al
pop edi
je short loc_6703f5
loc_6703a5:
mov al, byte ptr [esi + 031h]
test al, al
je short loc_6703b9
mov ecx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr [esi + 028h], ecx
mov byte ptr [esi + 031h], 0
loc_6703b9:
mov ecx, dword ptr [esi + 028h]
mov edx, dword ptr [esi + 02Ch]
add edx, ecx
mov ecx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
cmp ecx, edx
sbb al, al
inc al
test al, al
je short loc_6703f5
mov dword ptr [esi + 028h], ecx
mov dword ptr [esi + 02Ch], 032h
mov byte ptr [esi + 030h], 1
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
cmp eax, dword ptr [esi + 034h]
jb short loc_6703f5
mov ecx, dword ptr [esp + 0Ch]
push ecx
mov ecx, esi
call near ptr sub_66b4f0
loc_6703f5:
pop esi
pop ecx
ret 4
db 090h,090h,090h,090h,090h,090h
.text ends
end
