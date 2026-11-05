.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN4CPad20m_bMapPadOneToPadTwoE:byte
extern _ZN4CPad6GetPadEi:near
extern unk_b724de:byte
extern unk_b72cc8:byte
extern unk_b72ec8:byte
extern unk_b72eca:byte
extern unk_b72ecc:byte
extern unk_b72ece:byte
extern unk_b72ed0:byte
extern unk_b72ed2:byte
extern unk_b72ed4:byte
extern unk_b72ed6:byte
extern unk_b72ed8:byte
extern unk_b72eda:byte
extern unk_b72edc:byte
extern unk_b72ede:byte
extern unk_b72ee0:byte
extern unk_b72ee2:byte
extern unk_b72ee4:byte
extern unk_b72ee6:byte
extern unk_b72ee8:byte
extern unk_b72eea:byte
extern unk_b72eec:byte
extern unk_b72eee:byte
extern unk_b72ef0:byte
extern unk_b72ef2:byte
extern unk_b72ef4:byte
extern unk_b72ef6:byte
extern unk_b72ef8:byte
extern unk_b72efa:byte
extern unk_b72efc:byte
extern unk_b72efe:byte
extern unk_b72f00:byte
extern unk_b72f02:byte
extern unk_b72f04:byte
extern unk_b72f06:byte
extern unk_b72f08:byte
extern unk_b72f0a:byte
extern unk_b72f0c:byte
extern unk_b72f0e:byte
extern unk_b72f10:byte
extern unk_b72f12:byte
extern unk_b72f14:byte
extern unk_b72f16:byte
extern unk_b72f18:byte
extern unk_b72f1a:byte
extern unk_b72f1c:byte
extern unk_b72f1e:byte
public _HandleKeyDown
public loc_743e29
public loc_743e3a
public loc_743e4b
public loc_743e5c
public loc_743e6d
public loc_743e7e
public loc_743e8f
public loc_743ea0
public loc_743eb1
public loc_743ec2
public loc_743ed3
public loc_743ee4
public loc_743ef5
public loc_743f06
public loc_743f17
public loc_743f28
public loc_743f39
public loc_743f4a
public loc_743f5b
public loc_743f6c
public loc_743f7d
public loc_743f8e
public loc_743f9f
public loc_743fb0
public loc_743fc1
public loc_743fd2
public loc_743fe3
public loc_743ff4
public loc_744005
public loc_744016
public loc_744027
public loc_744038
public loc_744049
public loc_74405a
public loc_74406b
public loc_74407c
public loc_74408d
public loc_74409e
public loc_7440ac
public loc_7440ba
public loc_7440c8
public loc_7440d6
public loc_7440e4
public loc_7440f2
public loc_744100
public loc_74410f
public loc_744120
public loc_744141
public loc_744152
public loc_744163
public loc_744174
public loc_744185
public loc_744196
public loc_7441a7
public loc_7441b8
public loc_7441ca
public loc_7441dc
public loc_7441ee
public loc_744200
public loc_744212
public loc_744224
public loc_744236
public loc_744248
public loc_74425a
public loc_74426c
public loc_74427e
public loc_744290
public loc_7442a2
public loc_7442b4
public loc_7442c9
public loc_7442d8
public loc_7442e0
.text segment byte public use32 'CODE'
_HandleKeyDown:
push 0
call near ptr _ZN4CPad6GetPadEi
push 1
call near ptr _ZN4CPad6GetPadEi
mov ecx, dword ptr [esp + 0Ch]
mov edx, dword ptr [ecx]
add esp, 8
cmp edx, 0420h
db 0Fh,084h,0C5h,04h,00h,00h ; je 0x7442d8
lea ecx, [edx - 03E8h]
cmp ecx, 037h
db 0Fh,087h,0EDh,02h,00h,00h ; ja 0x74410f
db 0FFh,024h,08Dh ; jmp dword ptr [ecx*4 + 0x7442e0]
dd offset loc_7442e0
loc_743e29:
mov ecx, 0FFh
mov word ptr ds:[unk_b72ec8], cx
jmp near ptr loc_744120
loc_743e3a:
mov ecx, 0FFh
mov word ptr ds:[unk_b72eca], cx
jmp near ptr loc_744120
loc_743e4b:
mov ecx, 0FFh
mov word ptr ds:[unk_b72ecc], cx
jmp near ptr loc_744120
loc_743e5c:
mov ecx, 0FFh
mov word ptr ds:[unk_b72ece], cx
jmp near ptr loc_744120
loc_743e6d:
mov ecx, 0FFh
mov word ptr ds:[unk_b72ed0], cx
jmp near ptr loc_744120
loc_743e7e:
mov ecx, 0FFh
mov word ptr ds:[unk_b72ed2], cx
jmp near ptr loc_744120
loc_743e8f:
mov ecx, 0FFh
mov word ptr ds:[unk_b72ed4], cx
jmp near ptr loc_744120
loc_743ea0:
mov ecx, 0FFh
mov word ptr ds:[unk_b72ed6], cx
jmp near ptr loc_744120
loc_743eb1:
mov ecx, 0FFh
mov word ptr ds:[unk_b72ed8], cx
jmp near ptr loc_744120
loc_743ec2:
mov ecx, 0FFh
mov word ptr ds:[unk_b72eda], cx
jmp near ptr loc_744120
loc_743ed3:
mov ecx, 0FFh
mov word ptr ds:[unk_b72edc], cx
jmp near ptr loc_744120
loc_743ee4:
mov ecx, 0FFh
mov word ptr ds:[unk_b72ee2], cx
jmp near ptr loc_744120
loc_743ef5:
mov ecx, 0FFh
mov word ptr ds:[unk_b72eee], cx
jmp near ptr loc_744120
loc_743f06:
mov ecx, 0FFh
mov word ptr ds:[unk_b72ef0], cx
jmp near ptr loc_744120
loc_743f17:
mov ecx, 0FFh
mov word ptr ds:[unk_b72ef2], cx
jmp near ptr loc_744120
loc_743f28:
mov ecx, 0FFh
mov word ptr ds:[unk_b72ef4], cx
jmp near ptr loc_744120
loc_743f39:
mov ecx, 0FFh
mov word ptr ds:[unk_b72ef6], cx
jmp near ptr loc_744120
loc_743f4a:
mov ecx, 0FFh
mov word ptr ds:[unk_b72ef8], cx
jmp near ptr loc_744120
loc_743f5b:
mov ecx, 0FFh
mov word ptr ds:[unk_b72efa], cx
jmp near ptr loc_744120
loc_743f6c:
mov ecx, 0FFh
mov word ptr ds:[unk_b72efc], cx
jmp near ptr loc_744120
loc_743f7d:
mov ecx, 0FFh
mov word ptr ds:[unk_b72efe], cx
jmp near ptr loc_744120
loc_743f8e:
mov ecx, 0FFh
mov word ptr ds:[unk_b72f00], cx
jmp near ptr loc_744120
loc_743f9f:
mov ecx, 0FFh
mov word ptr ds:[unk_b72f02], cx
jmp near ptr loc_744120
loc_743fb0:
mov ecx, 0FFh
mov word ptr ds:[unk_b72ee4], cx
jmp near ptr loc_744120
loc_743fc1:
mov ecx, 0FFh
mov word ptr ds:[unk_b72ee6], cx
jmp near ptr loc_744120
loc_743fd2:
mov ecx, 0FFh
mov word ptr ds:[unk_b72ee8], cx
jmp near ptr loc_744120
loc_743fe3:
mov ecx, 0FFh
mov word ptr ds:[unk_b72eec], cx
jmp near ptr loc_744120
loc_743ff4:
mov ecx, 0FFh
mov word ptr ds:[unk_b72eea], cx
jmp near ptr loc_744120
loc_744005:
mov ecx, 0FFh
mov word ptr ds:[unk_b72f0a], cx
jmp near ptr loc_744120
loc_744016:
mov ecx, 0FFh
mov word ptr ds:[unk_b72ede], cx
jmp near ptr loc_744120
loc_744027:
mov ecx, 0FFh
mov word ptr ds:[unk_b72ee0], cx
jmp near ptr loc_744120
loc_744038:
mov ecx, 0FFh
mov word ptr ds:[unk_b72f04], cx
jmp near ptr loc_744120
loc_744049:
mov ecx, 0FFh
mov word ptr ds:[unk_b72f06], cx
jmp near ptr loc_744120
loc_74405a:
mov ecx, 0FFh
mov word ptr ds:[unk_b72f08], cx
jmp near ptr loc_744120
loc_74406b:
mov ecx, 0FFh
mov word ptr ds:[unk_b72f0c], cx
jmp near ptr loc_744120
loc_74407c:
mov ecx, 0FFh
mov word ptr ds:[unk_b72f10], cx
jmp near ptr loc_744120
loc_74408d:
mov ecx, 0FFh
mov word ptr ds:[unk_b72f0e], cx
jmp near ptr loc_744120
loc_74409e:
mov ecx, 0FFh
mov word ptr ds:[unk_b72f12], cx
jmp short loc_744120
loc_7440ac:
mov ecx, 0FFh
mov word ptr ds:[unk_b72f14], cx
jmp short loc_744120
loc_7440ba:
mov ecx, 0FFh
mov word ptr ds:[unk_b72f16], cx
jmp short loc_744120
loc_7440c8:
mov ecx, 0FFh
mov word ptr ds:[unk_b72f18], cx
jmp short loc_744120
loc_7440d6:
mov ecx, 0FFh
mov word ptr ds:[unk_b72f1a], cx
jmp short loc_744120
loc_7440e4:
mov ecx, 0FFh
mov word ptr ds:[unk_b72f1c], cx
jmp short loc_744120
loc_7440f2:
mov ecx, 0FFh
mov word ptr ds:[unk_b72f1e], cx
jmp short loc_744120
loc_744100:
mov ecx, 0FFh
mov word ptr [edx*2 + unk_b724de], cx
jmp short loc_744120
loc_74410f:
mov ecx, 0FFh
cmp edx, ecx
jge short loc_744120
mov word ptr [edx*2 + unk_b72cc8], cx
loc_744120:
push ebx
mov bl, byte ptr ds:[_ZN4CPad20m_bMapPadOneToPadTwoE]
test bl, bl
pop ebx
je near ptr loc_7442d8
cmp edx, 044h
jne short loc_744141
mov word ptr [eax + 078h], 080h
mov eax, 1
ret
loc_744141:
cmp edx, 041h
jne short loc_744152
mov word ptr [eax + 078h], 0FF80h
mov eax, 1
ret
loc_744152:
cmp edx, 057h
jne short loc_744163
mov word ptr [eax + 07Ah], 080h
mov eax, 1
ret
loc_744163:
cmp edx, 053h
jne short loc_744174
mov word ptr [eax + 07Ah], 0FF80h
mov eax, 1
ret
loc_744174:
cmp edx, 04Ah
jne short loc_744185
mov word ptr [eax + 07Ch], 080h
mov eax, 1
ret
loc_744185:
cmp edx, 047h
jne short loc_744196
mov word ptr [eax + 07Ch], 0FF80h
mov eax, 1
ret
loc_744196:
cmp edx, 059h
jne short loc_7441a7
mov word ptr [eax + 07Eh], 080h
mov eax, 1
ret
loc_7441a7:
cmp edx, 048h
jne short loc_7441b8
mov word ptr [eax + 07Eh], 0FF80h
mov eax, 1
ret
loc_7441b8:
cmp edx, 05Ah
jne short loc_7441ca
mov word ptr [eax + 080h], cx
mov eax, 1
ret
loc_7441ca:
cmp edx, 058h
jne short loc_7441dc
mov word ptr [eax + 082h], cx
mov eax, 1
ret
loc_7441dc:
cmp edx, 043h
jne short loc_7441ee
mov word ptr [eax + 084h], cx
mov eax, 1
ret
loc_7441ee:
cmp edx, 056h
jne short loc_744200
mov word ptr [eax + 086h], cx
mov eax, 1
ret
loc_744200:
cmp edx, 04Fh
jne short loc_744212
mov word ptr [eax + 088h], cx
mov eax, 1
ret
loc_744212:
cmp edx, 04Ch
jne short loc_744224
mov word ptr [eax + 08Ah], cx
mov eax, 1
ret
loc_744224:
cmp edx, 04Bh
jne short loc_744236
mov word ptr [eax + 08Ch], cx
mov eax, 1
ret
loc_744236:
cmp edx, 03Bh
jne short loc_744248
mov word ptr [eax + 08Eh], cx
mov eax, 1
ret
loc_744248:
cmp edx, 042h
jne short loc_74425a
mov word ptr [eax + 090h], cx
mov eax, 1
ret
loc_74425a:
cmp edx, 04Eh
jne short loc_74426c
mov word ptr [eax + 092h], cx
mov eax, 1
ret
loc_74426c:
cmp edx, 04Dh
jne short loc_74427e
mov word ptr [eax + 094h], cx
mov eax, 1
ret
loc_74427e:
cmp edx, 02Ch
jne short loc_744290
mov word ptr [eax + 096h], cx
mov eax, 1
ret
loc_744290:
cmp edx, 02Eh
jne short loc_7442a2
mov word ptr [eax + 098h], cx
mov eax, 1
ret
loc_7442a2:
cmp edx, 02Fh
jne short loc_7442b4
mov word ptr [eax + 09Ah], cx
mov eax, 1
ret
loc_7442b4:
cmp edx, 0417h
jne short loc_7442c9
mov word ptr [eax + 09Ch], cx
mov eax, 1
ret
loc_7442c9:
cmp edx, 041Ah
jne short loc_7442d8
mov word ptr [eax + 09Eh], cx
loc_7442d8:
mov eax, 1
ret
mov edi, edi
loc_7442e0:
dd offset loc_743e29
dd offset loc_744100
dd offset loc_744100
dd offset loc_744100
dd offset loc_744100
dd offset loc_744100
dd offset loc_744100
dd offset loc_744100
dd offset loc_744100
dd offset loc_744100
dd offset loc_744100
dd offset loc_744100
dd offset loc_744100
dd offset loc_743e3a
dd offset loc_743e4b
dd offset loc_743e5c
dd offset loc_743e6d
dd offset loc_743e7e
dd offset loc_743e8f
dd offset loc_743ea0
dd offset loc_743eb1
dd offset loc_743ec2
dd offset loc_743ed3
dd offset loc_743fb0
dd offset loc_743fc1
dd offset loc_743ff4
dd offset loc_743fd2
dd offset loc_743ef5
dd offset loc_743f06
dd offset loc_743f17
dd offset loc_743f28
dd offset loc_743f39
dd offset loc_743f4a
dd offset loc_743ee4
dd offset loc_743f5b
dd offset loc_743f6c
dd offset loc_743f7d
dd offset loc_743f8e
dd offset loc_743f9f
dd offset loc_743fe3
dd offset loc_744016
dd offset loc_744027
dd offset loc_744038
dd offset loc_744049
dd offset loc_74405a
dd offset loc_744005
dd offset loc_74406b
dd offset loc_74408d
dd offset loc_74407c
dd offset loc_74409e
dd offset loc_7440ac
dd offset loc_7440ba
dd offset loc_7440c8
dd offset loc_7440d6
dd offset loc_7440e4
dd offset loc_7440f2
.text ends
end
