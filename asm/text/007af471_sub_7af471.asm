.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_7af471
public loc_7af478
public loc_7af493
public loc_7af496
public loc_7af49a
public loc_7af49e
public loc_7af4a7
public loc_7af4b5
public loc_7af4cb
.text segment byte public use32 'CODE'
sub_7af471:
push esi
mov esi, dword ptr [esp + 8]
jmp short loc_7af496
loc_7af478:
mov eax, dword ptr [esi + 4]
dec eax
je short loc_7af4b5
sub eax, 4
je short loc_7af493
dec eax
dec eax
je short loc_7af4a7
dec eax
je short loc_7af49e
dec eax
dec eax
jne short loc_7af49a
mov esi, dword ptr [esi + 020h]
jmp short loc_7af496
loc_7af493:
mov esi, dword ptr [esi + 018h]
loc_7af496:
test esi, esi
jne short loc_7af478
loc_7af49a:
xor eax, eax
jmp short loc_7af4cb
loc_7af49e:
mov eax, dword ptr [esi + 01Ch]
imul eax, dword ptr [esi + 018h]
jmp short loc_7af4cb
loc_7af4a7:
push dword ptr [esi + 010h]
call near ptr sub_7af471
imul eax, dword ptr [esi + 014h]
jmp short loc_7af4cb
loc_7af4b5:
push edi
push dword ptr [esi + 0Ch]
call near ptr sub_7af471
push dword ptr [esi + 8]
mov edi, eax
call near ptr sub_7af471
add eax, edi
pop edi
loc_7af4cb:
pop esi
ret 4
.text ends
end
