.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN15CAEAudioUtility22GetRandomNumberInRangeEii:near
extern _ZN6CStats12GetStatValueEt:near
extern fZero:byte
extern unk_858b90:byte
extern unk_b62c1c:byte
public _ZN20CAERadioTrackManager19ChooseTalkRadioShowEv
public loc_4e8e94
public loc_4e8eb3
public loc_4e8eb5
public loc_4e8ed9
public loc_4e8f15
public loc_4e8f17
public loc_4e8f55
public loc_4e8f93
public loc_4e8fd1
public loc_4e8ff3
public loc_4e8ff5
public loc_4e9019
public loc_4e903b
public loc_4e903d
public loc_4e9061
public loc_4e90b9
public loc_4e90db
public loc_4e90dd
public loc_4e9101
public loc_4e9123
public loc_4e9125
public loc_4e9149
public loc_4e916b
public loc_4e916d
public loc_4e9191
public loc_4e91cf
public loc_4e91f1
public loc_4e91f3
public loc_4e921a
public loc_4e925b
public loc_4e929c
public loc_4e92dd
public loc_4e931e
public loc_4e935f
public loc_4e93a0
public loc_4e93e1
public loc_4e941f
public loc_4e945d
public loc_4e947f
public loc_4e9481
public loc_4e9487
public loc_4e94a0
public loc_4e94b1
.text segment byte public use32 'CODE'
_ZN20CAERadioTrackManager19ChooseTalkRadioShowEv:
sub esp, 020h
push ebx
push esi
push edi
or eax, 0FFFFFFFFh
mov ecx, 7
lea edi, [esp + 0Ch]
rep stosd
stosw
push 0136h
xor bl, bl
stosb
call near ptr _ZN6CStats12GetStatValueEt
add esp, 4
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jnp short loc_4e8e94
push 0137h
call near ptr _ZN6CStats12GetStatValueEt
fcomp dword ptr ds:[fZero]
add esp, 4
fnstsw ax
test ah, 044h
jp short loc_4e8e94
mov byte ptr [esp + 0Ch], 0Eh
jmp short loc_4e8eb3
loc_4e8e94:
push 0138h
call near ptr _ZN6CStats12GetStatValueEt
fcomp dword ptr ds:[fZero]
add esp, 4
fnstsw ax
test ah, 044h
jnp short loc_4e8eb5
mov byte ptr [esp + 0Ch], 0Fh
loc_4e8eb3:
mov bl, 1
loc_4e8eb5:
push 0139h
call near ptr _ZN6CStats12GetStatValueEt
fcomp dword ptr ds:[fZero]
add esp, 4
fnstsw ax
test ah, 044h
jp short loc_4e8ed9
movsx eax, bl
mov byte ptr [esp + eax*1 + 0Ch], 0Ch
jmp short loc_4e8f15
loc_4e8ed9:
push 0139h
call near ptr _ZN6CStats12GetStatValueEt
fcomp dword ptr ds:[fZero]
add esp, 4
fnstsw ax
test ah, 044h
jnp short loc_4e8f17
push 0138h
call near ptr _ZN6CStats12GetStatValueEt
fcomp dword ptr ds:[fZero]
add esp, 4
fnstsw ax
test ah, 044h
jp short loc_4e8f17
movsx ecx, bl
mov byte ptr [esp + ecx*1 + 0Ch], 0Dh
loc_4e8f15:
inc bl
loc_4e8f17:
push 013Bh
call near ptr _ZN6CStats12GetStatValueEt
fcomp dword ptr ds:[fZero]
add esp, 4
fnstsw ax
test ah, 044h
jnp short loc_4e8f55
push 013Ch
call near ptr _ZN6CStats12GetStatValueEt
fcomp dword ptr ds:[fZero]
add esp, 4
fnstsw ax
test ah, 044h
jp short loc_4e8f55
movsx edx, bl
mov byte ptr [esp + edx*1 + 0Ch], 6
inc bl
loc_4e8f55:
push 012Eh
call near ptr _ZN6CStats12GetStatValueEt
fcomp dword ptr ds:[fZero]
add esp, 4
fnstsw ax
test ah, 044h
jnp short loc_4e8f93
push 013Ah
call near ptr _ZN6CStats12GetStatValueEt
fcomp dword ptr ds:[fZero]
add esp, 4
fnstsw ax
test ah, 044h
jp short loc_4e8f93
movsx eax, bl
mov byte ptr [esp + eax*1 + 0Ch], 3
jmp short loc_4e8ff3
loc_4e8f93:
push 013Ch
call near ptr _ZN6CStats12GetStatValueEt
fcomp dword ptr ds:[fZero]
add esp, 4
fnstsw ax
test ah, 044h
jnp short loc_4e8fd1
push 013Dh
call near ptr _ZN6CStats12GetStatValueEt
fcomp dword ptr ds:[fZero]
add esp, 4
fnstsw ax
test ah, 044h
jp short loc_4e8fd1
movsx ecx, bl
mov byte ptr [esp + ecx*1 + 0Ch], 4
jmp short loc_4e8ff3
loc_4e8fd1:
push 013Dh
call near ptr _ZN6CStats12GetStatValueEt
fcomp dword ptr ds:[fZero]
add esp, 4
fnstsw ax
test ah, 044h
jnp short loc_4e8ff5
movsx edx, bl
mov byte ptr [esp + edx*1 + 0Ch], 5
loc_4e8ff3:
inc bl
loc_4e8ff5:
push 013Eh
call near ptr _ZN6CStats12GetStatValueEt
fcomp dword ptr ds:[fZero]
add esp, 4
fnstsw ax
test ah, 044h
jp short loc_4e9019
movsx eax, bl
mov byte ptr [esp + eax*1 + 0Ch], 7
jmp short loc_4e903b
loc_4e9019:
push 013Eh
call near ptr _ZN6CStats12GetStatValueEt
fcomp dword ptr ds:[fZero]
add esp, 4
fnstsw ax
test ah, 044h
jnp short loc_4e903d
movsx ecx, bl
mov byte ptr [esp + ecx*1 + 0Ch], 8
loc_4e903b:
inc bl
loc_4e903d:
push 013Fh
call near ptr _ZN6CStats12GetStatValueEt
fcomp dword ptr ds:[fZero]
add esp, 4
fnstsw ax
test ah, 044h
jp short loc_4e9061
movsx edx, bl
mov byte ptr [esp + edx*1 + 0Ch], 9
jmp short loc_4e90db
loc_4e9061:
push 013Fh
call near ptr _ZN6CStats12GetStatValueEt
fcomp dword ptr ds:[fZero]
add esp, 4
fnstsw ax
test ah, 044h
jnp short loc_4e90b9
push 0130h
call near ptr _ZN6CStats12GetStatValueEt
fcomp dword ptr ds:[fZero]
add esp, 4
fnstsw ax
test ah, 044h
jp short loc_4e90b9
push 0140h
call near ptr _ZN6CStats12GetStatValueEt
fcomp dword ptr ds:[fZero]
add esp, 4
fnstsw ax
test ah, 044h
jp short loc_4e90b9
movsx eax, bl
mov byte ptr [esp + eax*1 + 0Ch], 0Ah
jmp short loc_4e90db
loc_4e90b9:
push 0140h
call near ptr _ZN6CStats12GetStatValueEt
fcomp dword ptr ds:[fZero]
add esp, 4
fnstsw ax
test ah, 044h
jnp short loc_4e90dd
movsx ecx, bl
mov byte ptr [esp + ecx*1 + 0Ch], 0Bh
loc_4e90db:
inc bl
loc_4e90dd:
push 0141h
call near ptr _ZN6CStats12GetStatValueEt
fcomp dword ptr ds:[fZero]
add esp, 4
fnstsw ax
test ah, 044h
jp short loc_4e9101
movsx edx, bl
mov byte ptr [esp + edx*1 + 0Ch], 01Bh
jmp short loc_4e9123
loc_4e9101:
push 0141h
call near ptr _ZN6CStats12GetStatValueEt
fcomp dword ptr ds:[fZero]
add esp, 4
fnstsw ax
test ah, 044h
jnp short loc_4e9125
movsx eax, bl
mov byte ptr [esp + eax*1 + 0Ch], 01Ch
loc_4e9123:
inc bl
loc_4e9125:
push 0142h
call near ptr _ZN6CStats12GetStatValueEt
fcomp dword ptr ds:[fZero]
add esp, 4
fnstsw ax
test ah, 044h
jp short loc_4e9149
movsx ecx, bl
mov byte ptr [esp + ecx*1 + 0Ch], 01Dh
jmp short loc_4e916b
loc_4e9149:
push 0142h
call near ptr _ZN6CStats12GetStatValueEt
fcomp dword ptr ds:[fZero]
add esp, 4
fnstsw ax
test ah, 044h
jnp short loc_4e916d
movsx edx, bl
mov byte ptr [esp + edx*1 + 0Ch], 01Eh
loc_4e916b:
inc bl
loc_4e916d:
push 0143h
call near ptr _ZN6CStats12GetStatValueEt
fcomp dword ptr ds:[fZero]
add esp, 4
fnstsw ax
test ah, 044h
jp short loc_4e9191
movsx eax, bl
mov byte ptr [esp + eax*1 + 0Ch], 0
jmp short loc_4e91f1
loc_4e9191:
push 0144h
call near ptr _ZN6CStats12GetStatValueEt
fcomp dword ptr ds:[fZero]
add esp, 4
fnstsw ax
test ah, 044h
jnp short loc_4e91cf
push 0145h
call near ptr _ZN6CStats12GetStatValueEt
fcomp dword ptr ds:[fZero]
add esp, 4
fnstsw ax
test ah, 044h
jp short loc_4e91cf
movsx ecx, bl
mov byte ptr [esp + ecx*1 + 0Ch], 1
jmp short loc_4e91f1
loc_4e91cf:
push 0146h
call near ptr _ZN6CStats12GetStatValueEt
fcomp dword ptr ds:[fZero]
add esp, 4
fnstsw ax
test ah, 044h
jnp short loc_4e91f3
movsx edx, bl
mov byte ptr [esp + edx*1 + 0Ch], 2
loc_4e91f1:
inc bl
loc_4e91f3:
push 012Eh
call near ptr _ZN6CStats12GetStatValueEt
fcomp dword ptr ds:[fZero]
add esp, 4
fnstsw ax
test ah, 044h
jp short loc_4e921a
movsx eax, bl
mov byte ptr [esp + eax*1 + 0Ch], 010h
jmp near ptr loc_4e947f
loc_4e921a:
push 012Eh
call near ptr _ZN6CStats12GetStatValueEt
fcomp dword ptr ds:[fZero]
add esp, 4
fnstsw ax
test ah, 044h
jnp short loc_4e925b
push 012Fh
call near ptr _ZN6CStats12GetStatValueEt
fcomp dword ptr ds:[fZero]
add esp, 4
fnstsw ax
test ah, 044h
jp short loc_4e925b
movsx ecx, bl
mov byte ptr [esp + ecx*1 + 0Ch], 011h
jmp near ptr loc_4e947f
loc_4e925b:
push 012Fh
call near ptr _ZN6CStats12GetStatValueEt
fcomp dword ptr ds:[fZero]
add esp, 4
fnstsw ax
test ah, 044h
jnp short loc_4e929c
push 0143h
call near ptr _ZN6CStats12GetStatValueEt
fcomp dword ptr ds:[fZero]
add esp, 4
fnstsw ax
test ah, 044h
jp short loc_4e929c
movsx edx, bl
mov byte ptr [esp + edx*1 + 0Ch], 012h
jmp near ptr loc_4e947f
loc_4e929c:
push 0143h
call near ptr _ZN6CStats12GetStatValueEt
fcomp dword ptr ds:[fZero]
add esp, 4
fnstsw ax
test ah, 044h
jnp short loc_4e92dd
push 0130h
call near ptr _ZN6CStats12GetStatValueEt
fcomp dword ptr ds:[fZero]
add esp, 4
fnstsw ax
test ah, 044h
jp short loc_4e92dd
movsx eax, bl
mov byte ptr [esp + eax*1 + 0Ch], 013h
jmp near ptr loc_4e947f
loc_4e92dd:
push 0130h
call near ptr _ZN6CStats12GetStatValueEt
fcomp dword ptr ds:[fZero]
add esp, 4
fnstsw ax
test ah, 044h
jnp short loc_4e931e
push 0131h
call near ptr _ZN6CStats12GetStatValueEt
fcomp dword ptr ds:[fZero]
add esp, 4
fnstsw ax
test ah, 044h
jp short loc_4e931e
movsx ecx, bl
mov byte ptr [esp + ecx*1 + 0Ch], 014h
jmp near ptr loc_4e947f
loc_4e931e:
push 0131h
call near ptr _ZN6CStats12GetStatValueEt
fcomp dword ptr ds:[fZero]
add esp, 4
fnstsw ax
test ah, 044h
jnp short loc_4e935f
push 0132h
call near ptr _ZN6CStats12GetStatValueEt
fcomp dword ptr ds:[fZero]
add esp, 4
fnstsw ax
test ah, 044h
jp short loc_4e935f
movsx edx, bl
mov byte ptr [esp + edx*1 + 0Ch], 015h
jmp near ptr loc_4e947f
loc_4e935f:
push 0132h
call near ptr _ZN6CStats12GetStatValueEt
fcomp dword ptr ds:[fZero]
add esp, 4
fnstsw ax
test ah, 044h
jnp short loc_4e93a0
push 0133h
call near ptr _ZN6CStats12GetStatValueEt
fcomp dword ptr ds:[fZero]
add esp, 4
fnstsw ax
test ah, 044h
jp short loc_4e93a0
movsx eax, bl
mov byte ptr [esp + eax*1 + 0Ch], 016h
jmp near ptr loc_4e947f
loc_4e93a0:
push 0133h
call near ptr _ZN6CStats12GetStatValueEt
fcomp dword ptr ds:[fZero]
add esp, 4
fnstsw ax
test ah, 044h
jnp short loc_4e93e1
push 0134h
call near ptr _ZN6CStats12GetStatValueEt
fcomp dword ptr ds:[fZero]
add esp, 4
fnstsw ax
test ah, 044h
jp short loc_4e93e1
movsx ecx, bl
mov byte ptr [esp + ecx*1 + 0Ch], 017h
jmp near ptr loc_4e947f
loc_4e93e1:
push 0134h
call near ptr _ZN6CStats12GetStatValueEt
fcomp dword ptr ds:[fZero]
add esp, 4
fnstsw ax
test ah, 044h
jnp short loc_4e941f
push 0135h
call near ptr _ZN6CStats12GetStatValueEt
fcomp dword ptr ds:[fZero]
add esp, 4
fnstsw ax
test ah, 044h
jp short loc_4e941f
movsx edx, bl
mov byte ptr [esp + edx*1 + 0Ch], 018h
jmp short loc_4e947f
loc_4e941f:
push 0135h
call near ptr _ZN6CStats12GetStatValueEt
fcomp dword ptr ds:[fZero]
add esp, 4
fnstsw ax
test ah, 044h
jnp short loc_4e945d
push 0B5h
call near ptr _ZN6CStats12GetStatValueEt
fcomp dword ptr ds:[unk_858b90]
add esp, 4
fnstsw ax
test ah, 044h
jnp short loc_4e945d
movsx eax, bl
mov byte ptr [esp + eax*1 + 0Ch], 019h
jmp short loc_4e947f
loc_4e945d:
push 0B5h
call near ptr _ZN6CStats12GetStatValueEt
fcomp dword ptr ds:[unk_858b90]
add esp, 4
fnstsw ax
test ah, 044h
jp short loc_4e9481
movsx ecx, bl
mov byte ptr [esp + ecx*1 + 0Ch], 01Ah
loc_4e947f:
inc bl
loc_4e9481:
movsx eax, bl
lea esi, [eax - 1]
loc_4e9487:
push esi
push 0
call near ptr _ZN15CAEAudioUtility22GetRandomNumberInRangeEii
mov al, byte ptr [esp + eax*1 + 014h]
add esp, 8
xor dl, dl
test esi, esi
jle short loc_4e94b1
xor ecx, ecx
mov edi, edi
loc_4e94a0:
cmp al, byte ptr [ecx + unk_b62c1c]
je short loc_4e9487
inc dl
movsx ecx, dl
cmp ecx, esi
jl short loc_4e94a0
loc_4e94b1:
pop edi
pop esi
pop ebx
add esp, 020h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
