.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
public sub_4daac0
public loc_4daad0
public loc_4daae4
public loc_4dab48
.text segment byte public use32 'CODE'
sub_4daac0:
xor eax, eax
lea edx, [ecx + 0210h]
push esi
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_4daad0:
cmp dword ptr [edx], 0
je short loc_4daae4
inc eax
add edx, 014h
cmp eax, 012Ch
jl short loc_4daad0
pop esi
ret 018h
loc_4daae4:
mov esi, dword ptr [esp + 8]
lea edx, [eax + eax*4 + 082h]
mov dword ptr [ecx + edx*4], esi
mov edx, dword ptr [esp + 0Ch]
lea eax, [eax + eax*4]
lea eax, [ecx + eax*4]
mov dword ptr [eax + 020Ch], edx
mov dl, byte ptr [esp + 010h]
mov byte ptr [eax + 0219h], dl
mov dl, byte ptr [esp + 014h]
mov byte ptr [eax + 021Ah], dl
mov edx, dword ptr [esp + 018h]
mov dword ptr [eax + 0210h], edx
mov edx, dword ptr [esp + 01Ch]
cmp edx, 2
mov byte ptr [eax + 0218h], dl
jne short loc_4dab48
mov edx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
add edx, 064h
mov dword ptr [eax + 0214h], edx
inc dword ptr [ecx + 0204h]
pop esi
ret 018h
loc_4dab48:
mov dword ptr [eax + 0214h], 0
inc dword ptr [ecx + 0204h]
pop esi
ret 018h
db 090h,090h,090h,090h
.text ends
end
