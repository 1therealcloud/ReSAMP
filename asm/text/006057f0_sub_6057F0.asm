.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CPools11ms_pPedPoolE:byte
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern __ftol2:near
extern _rand:near
extern unk_858628:byte
extern unk_858b14:byte
extern unk_858b58:byte
extern unk_8599d0:byte
extern unk_86cd80:byte
extern unk_8d2358:byte
public _sub_6057F0
public loc_605820
public loc_605a02
public loc_605a1b
.text segment byte public use32 'CODE'
_sub_6057F0:
sub esp, 010h
push ebp
mov ebp, dword ptr ds:[_ZN6CPools11ms_pPedPoolE]
mov ecx, dword ptr [ebp + 8]
push edi
xor edi, edi
cmp ecx, edi
mov dword ptr [esp + 014h], ecx
jle near ptr loc_605a1b
push ebx
push esi
mov dword ptr [esp + 010h], edi
mov bl, 1
jmp short loc_605820
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_605820:
mov eax, dword ptr [ebp + 4]
cmp byte ptr [edi + eax*1], 0
js near ptr loc_605a02
mov eax, dword ptr [ebp]
add eax, dword ptr [esp + 010h]
je near ptr loc_605a02
mov esi, dword ptr [eax + 047Ch]
call near ptr _rand
and eax, 0FFFFh
mov dword ptr [esp + 014h], eax
fild dword ptr [esp + 014h]
fmul dword ptr ds:[unk_858b14]
fmul dword ptr ds:[unk_8599d0]
call near ptr __ftol2
mov dword ptr [esi + 0D8h], eax
call near ptr _rand
and eax, 0FFFFh
mov dword ptr [esp + 014h], eax
fild dword ptr [esp + 014h]
fmul dword ptr ds:[unk_858b14]
fmul dword ptr ds:[unk_8599d0]
call near ptr __ftol2
mov dword ptr [esi + 0128h], eax
call near ptr _rand
mov ecx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
and eax, 0FFFFh
mov dword ptr [esp + 014h], eax
fild dword ptr [esp + 014h]
mov dword ptr [esi + 0190h], ecx
fmul dword ptr ds:[unk_858b14]
fmul dword ptr ds:[unk_858b58]
call near ptr __ftol2
mov dword ptr [esi + 0194h], eax
mov byte ptr [esi + 0198h], bl
call near ptr _rand
mov edx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
and eax, 0FFFFh
mov dword ptr [esp + 014h], eax
fild dword ptr [esp + 014h]
mov dword ptr [esi + 019Ch], edx
fmul dword ptr ds:[unk_858b14]
fmul dword ptr ds:[unk_858b58]
call near ptr __ftol2
mov dword ptr [esi + 01A0h], eax
mov byte ptr [esi + 01A4h], bl
call near ptr _rand
and eax, 0FFFFh
mov dword ptr [esp + 014h], eax
fild dword ptr [esp + 014h]
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr [esi + 01ACh], eax
fmul dword ptr ds:[unk_858b14]
fmul dword ptr ds:[unk_86cd80]
call near ptr __ftol2
mov dword ptr [esi + 01B0h], eax
mov byte ptr [esi + 01B4h], bl
mov ecx, dword ptr ds:[unk_8d2358]
mov dword ptr [esp + 018h], ecx
call near ptr _rand
mov edx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
and eax, 0FFFFh
mov dword ptr [esp + 014h], eax
fild dword ptr [esp + 014h]
mov dword ptr [esi + 0238h], edx
fmul dword ptr ds:[unk_858b14]
fild dword ptr [esp + 018h]
fmul st(0), st(1)
call near ptr __ftol2
fstp st(0)
mov dword ptr [esi + 023Ch], eax
mov byte ptr [esi + 0240h], bl
call near ptr _rand
and eax, 0FFFFh
mov dword ptr [esp + 018h], eax
fild dword ptr [esp + 018h]
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr [esi + 0248h], eax
fmul dword ptr ds:[unk_858b14]
fmul dword ptr ds:[unk_858b58]
call near ptr __ftol2
mov dword ptr [esi + 024Ch], eax
mov byte ptr [esi + 0250h], bl
call near ptr _rand
and eax, 0FFFFh
mov dword ptr [esp + 018h], eax
fild dword ptr [esp + 018h]
mov ecx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr [esi + 0254h], ecx
fmul dword ptr ds:[unk_858b14]
fmul dword ptr ds:[unk_858628]
call near ptr __ftol2
mov ecx, dword ptr [esp + 01Ch]
mov dword ptr [esi + 0258h], eax
mov byte ptr [esi + 025Ch], bl
loc_605a02:
mov edx, dword ptr [esp + 010h]
inc edi
add edx, 07C4h
cmp edi, ecx
mov dword ptr [esp + 010h], edx
jl near ptr loc_605820
pop esi
pop ebx
loc_605a1b:
pop edi
pop ebp
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
