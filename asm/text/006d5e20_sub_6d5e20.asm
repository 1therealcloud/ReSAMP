.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _rand:near
public sub_6d5e20
public loc_6d5e50
.text segment byte public use32 'CODE'
sub_6d5e20:
mov edx, 0FFFFh
push ebx
push esi
mov esi, ecx
mov word ptr [esi], dx
mov word ptr [esi + 4], dx
mov word ptr [esi + 8], dx
mov word ptr [esi + 014h], dx
mov word ptr [esi + 016h], dx
push edi
mov word ptr [esi + 018h], dx
lea eax, [esi + 068h]
mov ecx, 8
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_6d5e50:
mov word ptr [eax], dx
add eax, 4
dec ecx
jne short loc_6d5e50
xor ebx, ebx
mov al, 1
mov byte ptr [esi + 026h], al
mov byte ptr [esi + 025h], al
mov al, byte ptr [esi + 04Bh]
mov dl, 0FCh
and al, dl
mov byte ptr [esi + 04Bh], al
mov cl, 0Ah
and al, 7
mov dword ptr [esi + 0Ch], ebx
mov dword ptr [esi + 010h], 03E8h
mov byte ptr [esi + 028h], bl
mov byte ptr [esi + 027h], bl
mov byte ptr [esi + 029h], bl
mov byte ptr [esi + 02Ah], bl
mov byte ptr [esi + 02Bh], bl
mov byte ptr [esi + 040h], cl
mov dword ptr [esi + 038h], 041200000h
mov word ptr [esi + 088h], bx
mov dword ptr [esi + 08Ch], ebx
mov edi, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov byte ptr [esi + 04Bh], al
mov al, byte ptr [esi + 04Ch]
and al, dl
mov dword ptr [esi + 01Ch], edi
mov dword ptr [esi + 020h], edi
mov byte ptr [esi + 041h], bl
mov dword ptr [esi + 044h], 03F800000h
mov byte ptr [esi + 094h], 0FFh
mov byte ptr [esi + 035h], bl
mov byte ptr [esi + 04Dh], 014h
mov dword ptr [esi + 030h], ebx
mov byte ptr [esi + 034h], bl
mov byte ptr [esi + 049h], bl
mov byte ptr [esi + 04Ah], bl
mov byte ptr [esi + 04Eh], cl
mov byte ptr [esi + 04Fh], cl
mov byte ptr [esi + 095h], bl
mov byte ptr [esi + 04Ch], al
call near ptr _rand
and al, 7
add al, 2
mov byte ptr [esi + 050h], al
pop edi
mov dword ptr [esi + 090h], ebx
mov dword ptr [esi + 03Ch], ebx
mov eax, esi
pop esi
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
