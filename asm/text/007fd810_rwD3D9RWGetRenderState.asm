.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_c99290:byte
extern unk_c9a4c0:byte
extern unk_c9a4c4:byte
extern unk_c9a4c8:byte
extern unk_c9a4cc:byte
extern unk_c9a4d0:byte
extern unk_c9a4d4:byte
extern unk_c9a4d8:byte
extern unk_c9a4dc:byte
extern unk_c9a4e0:byte
extern unk_c9a4e4:byte
extern unk_c9a4e8:byte
extern unk_c9a4f0:byte
extern unk_c9a4f4:byte
extern unk_c9a4f8:byte
extern unk_c9a4fc:byte
extern unk_c9a500:byte
extern unk_c9a504:byte
extern unk_c9a508:byte
extern unk_c9a50c:byte
extern unk_c9a510:byte
extern unk_c9a514:byte
extern unk_c9a518:byte
extern unk_c9a5c8:byte
extern unk_c9a5cc:byte
extern unk_c9a5d0:byte
public __rwD3D9RWGetRenderState
public loc_7fd821
public loc_7fd833
public loc_7fd845
public loc_7fd856
public loc_7fd868
public loc_7fd883
public loc_7fd88d
public loc_7fd890
public loc_7fd8a2
public loc_7fd8b4
public loc_7fd8c5
public loc_7fd8d7
public loc_7fd8e9
public loc_7fd8fa
public loc_7fd90c
public loc_7fd91e
public loc_7fd92f
public loc_7fd941
public loc_7fd953
public loc_7fd964
public loc_7fd976
public loc_7fd988
public loc_7fd999
public loc_7fd9ab
public loc_7fd9bd
public loc_7fd9ce
public loc_7fd9e0
public loc_7fd9f2
public loc_7fda03
public loc_7fda18
.text segment byte public use32 'CODE'
__rwD3D9RWGetRenderState:
mov eax, dword ptr [esp + 4]
dec eax
cmp eax, 01Dh
db 077h,073h ; ja 0x7fd88d
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x7fda18]
dd offset loc_7fda18
loc_7fd821:
mov ecx, dword ptr [esp + 8]
mov edx, dword ptr ds:[unk_c9a4f4]
mov eax, 1
mov dword ptr [ecx], edx
ret
loc_7fd833:
mov eax, dword ptr [esp + 8]
mov ecx, dword ptr ds:[unk_c9a4f8]
mov dword ptr [eax], ecx
mov eax, 1
ret
loc_7fd845:
mov edx, dword ptr [esp + 8]
mov eax, dword ptr ds:[unk_c9a500]
mov dword ptr [edx], eax
mov eax, 1
ret
loc_7fd856:
fld dword ptr ds:[unk_c9a4fc]
mov ecx, dword ptr [esp + 8]
mov eax, 1
fstp dword ptr [ecx]
ret
loc_7fd868:
mov eax, dword ptr ds:[unk_c9a50c]
mov ecx, dword ptr ds:[unk_c9a510]
cmp eax, ecx
jne short loc_7fd883
mov edx, dword ptr [esp + 8]
mov dword ptr [edx], eax
mov eax, 1
ret
loc_7fd883:
mov eax, dword ptr [esp + 8]
mov dword ptr [eax], 0
loc_7fd88d:
xor eax, eax
ret
loc_7fd890:
mov ecx, dword ptr [esp + 8]
mov edx, dword ptr ds:[unk_c9a50c]
mov eax, 1
mov dword ptr [ecx], edx
ret
loc_7fd8a2:
mov eax, dword ptr [esp + 8]
mov ecx, dword ptr ds:[unk_c9a510]
mov dword ptr [eax], ecx
mov eax, 1
ret
loc_7fd8b4:
mov edx, dword ptr [esp + 8]
mov eax, dword ptr ds:[unk_c9a514]
mov dword ptr [edx], eax
mov eax, 1
ret
loc_7fd8c5:
mov ecx, dword ptr [esp + 8]
mov edx, dword ptr ds:[unk_c9a508]
mov eax, 1
mov dword ptr [ecx], edx
ret
loc_7fd8d7:
mov eax, dword ptr [esp + 8]
mov ecx, dword ptr ds:[unk_c9a4c0]
mov dword ptr [eax], ecx
mov eax, 1
ret
loc_7fd8e9:
mov edx, dword ptr [esp + 8]
mov eax, dword ptr ds:[unk_c9a4c4]
mov dword ptr [edx], eax
mov eax, 1
ret
loc_7fd8fa:
mov ecx, dword ptr [esp + 8]
mov edx, dword ptr ds:[unk_c9a5c8]
mov eax, 1
mov dword ptr [ecx], edx
ret
loc_7fd90c:
mov eax, dword ptr [esp + 8]
mov ecx, dword ptr ds:[unk_c9a5cc]
mov dword ptr [eax], ecx
mov eax, 1
ret
loc_7fd91e:
mov edx, dword ptr [esp + 8]
mov eax, dword ptr ds:[unk_c9a504]
mov dword ptr [edx], eax
mov eax, 1
ret
loc_7fd92f:
mov ecx, dword ptr [esp + 8]
mov edx, dword ptr ds:[unk_c9a4e8]
mov eax, 1
mov dword ptr [ecx], edx
ret
loc_7fd941:
mov eax, dword ptr [esp + 8]
mov ecx, dword ptr ds:[unk_c9a518]
mov dword ptr [eax], ecx
mov eax, 1
ret
loc_7fd953:
mov edx, dword ptr [esp + 8]
mov eax, dword ptr ds:[unk_c9a4f0]
mov dword ptr [edx], eax
mov eax, 1
ret
loc_7fd964:
mov ecx, dword ptr [esp + 8]
mov edx, dword ptr ds:[unk_c9a4c8]
mov eax, 1
mov dword ptr [ecx], edx
ret
loc_7fd976:
mov eax, dword ptr [esp + 8]
mov ecx, dword ptr ds:[unk_c9a4cc]
mov dword ptr [eax], ecx
mov eax, 1
ret
loc_7fd988:
mov edx, dword ptr [esp + 8]
mov eax, dword ptr ds:[unk_c9a4d0]
mov dword ptr [edx], eax
mov eax, 1
ret
loc_7fd999:
mov ecx, dword ptr [esp + 8]
mov edx, dword ptr ds:[unk_c9a4d4]
mov eax, 1
mov dword ptr [ecx], edx
ret
loc_7fd9ab:
mov eax, dword ptr [esp + 8]
mov ecx, dword ptr ds:[unk_c9a4d8]
mov dword ptr [eax], ecx
mov eax, 1
ret
loc_7fd9bd:
mov edx, dword ptr [esp + 8]
mov eax, dword ptr ds:[unk_c9a4dc]
mov dword ptr [edx], eax
mov eax, 1
ret
loc_7fd9ce:
mov ecx, dword ptr [esp + 8]
mov edx, dword ptr ds:[unk_c9a4e0]
mov eax, 1
mov dword ptr [ecx], edx
ret
loc_7fd9e0:
mov eax, dword ptr [esp + 8]
mov ecx, dword ptr ds:[unk_c9a4e4]
mov dword ptr [eax], ecx
mov eax, 1
ret
loc_7fd9f2:
mov edx, dword ptr [esp + 8]
mov eax, dword ptr ds:[unk_c9a5d0]
mov dword ptr [edx], eax
mov eax, 1
ret
loc_7fda03:
mov ecx, dword ptr [esp + 8]
mov edx, dword ptr ds:[unk_c99290]
mov eax, 1
mov dword ptr [ecx], edx
ret
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_7fda18:
dd offset loc_7fd8c5
dd offset loc_7fd868
dd offset loc_7fd890
dd offset loc_7fd8a2
dd offset loc_7fd88d
dd offset loc_7fd8e9
dd offset loc_7fd91e
dd offset loc_7fd8d7
dd offset loc_7fd8b4
dd offset loc_7fd8fa
dd offset loc_7fd90c
dd offset loc_7fd92f
dd offset loc_7fd941
dd offset loc_7fd821
dd offset loc_7fd845
dd offset loc_7fd833
dd offset loc_7fd856
dd offset loc_7fd88d
dd offset loc_7fd88d
dd offset loc_7fd953
dd offset loc_7fd964
dd offset loc_7fd976
dd offset loc_7fd988
dd offset loc_7fd999
dd offset loc_7fd9ab
dd offset loc_7fd9bd
dd offset loc_7fd9ce
dd offset loc_7fd9e0
dd offset loc_7fd9f2
dd offset loc_7fda03
.text ends
end
