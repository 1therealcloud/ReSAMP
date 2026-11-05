.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern sub_66afd0:near
extern sub_66fda0:near
extern sub_670100:near
public CTask_85A200__m30
public loc_672620
public loc_672646
public loc_672683
.text segment byte public use32 'CODE'
CTask_85A200__m30:
push esi
mov esi, ecx
mov al, byte ptr [esi + 030h]
test al, al
push edi
mov edi, 032h
mov dl, 1
jne short loc_672620
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr [esi + 028h], eax
mov dword ptr [esi + 02Ch], edi
mov byte ptr [esi + 030h], dl
loc_672620:
mov ecx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
cmp ecx, dword ptr [esi + 034h]
jb short loc_672683
mov al, byte ptr [esi + 030h]
test al, al
je short loc_672683
mov al, byte ptr [esi + 031h]
test al, al
je short loc_672646
mov dword ptr [esi + 028h], ecx
mov byte ptr [esi + 031h], 0
mov ecx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
loc_672646:
mov eax, dword ptr [esi + 02Ch]
add eax, dword ptr [esi + 028h]
cmp ecx, eax
sbb al, al
inc al
test al, al
je short loc_672683
mov dword ptr [esi + 02Ch], edi
mov edi, dword ptr [esp + 0Ch]
mov dword ptr [esi + 028h], ecx
push edi
mov ecx, esi
mov byte ptr [esi + 030h], dl
call near ptr sub_670100
test al, al
jne short loc_672683
push edi
mov ecx, esi
call near ptr sub_66fda0
test al, al
jne short loc_672683
push edi
mov ecx, esi
call near ptr sub_66afd0
loc_672683:
pop edi
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
