                                local vector = Vector3.new(moveDirection.X, 0, moveDirection.Z)

                                if vector.Magnitude > 0 then
                                    unit = unit:Lerp(vector.Unit, math.min(deltaTime * 12, 1)).Unit
                                end

                                tbl12.ResetVelocity(v24 or torso)

                                if v22 then
                                    local v26 = torso
                                    local v27 = v22
                                    position = v22.Position
                                    v26.CFrame = v27
                                    v22 = nil
                                else
                                    torso.CFrame = CFrame.lookAt(position, position + unit)
                                end

                                v25.Sit = sit

                                if not neck or not neck.Enabled then
                                    tbl12.ToggleCollisions(v23, false)
                                    tbl12.RepositionLimbs(v23, true)
                                end

                                for _, v26 in ipairs(v25:GetPlayingAnimationTracks()) do
                                    if v26.Animation.AnimationId == "rbxassetid://7047322890" then
                                        v26:Stop()
                                    end
                                end

                                if v24 and v24:FindFirstChild("Scream") then
                                    v24.Scream.Playing = false
                                end

                                if not isHeld.Value or not tbl8.AntiGrab then
                                    tbl7.States["Anti Grab"] = false

                                    if sit then
                                        task.delay(0.1, function()
                                            if not v25.SeatPart then
                                                v25.Sit = false
                                                v25:ChangeState(Enum.HumanoidStateType.Running)
                                            end
                                        end)
                                    end

                                    v25.AutoRotate = true
                                    connection:Disconnect()
                                end
                            end)
                        end
                    end

                    do
                        local tbl16 = nil
                        local flag12 = nil

                        local function fn21(arg)
                            if not arg.Parent or arg.Health <= 0 then
                                return
                            end
                            arg.Sit = true
                            task.wait(0.05)

                            if arg.Parent then
                                arg.Sit = false
                            end

                            task.wait(0.05)
                        end

                        local function fn22()
                            if not tbl16 then
                                return
                            end

                            for _, v23 in tbl16.Connections, nil, nil do
                                v23:Disconnect()
                            end

                            table.clear(tbl16.Connections)

                            if tbl16.BP then
                                tbl16.BP:Destroy()
                                tbl16.BP = nil
                            end

                            local hum = tbl16.Hum
                            local hrp = tbl16.HRP

                            if hum and hum.Parent then
                                hum:SetStateEnabled(Enum.HumanoidStateType.Jumping, tbl16.Jumping)

                                if hum.SeatPart == tbl16.Seat or not hum.SeatPart then
                                    hum.Sit = false
                                end
                            end

                            if tbl16.Ragdoll and hrp and hrp.Parent then
                                tbl11.RagdollRemote:FireServer(hrp, 0.15)
                            end

                            local v23 = tbl16
                            local v24 = tbl16
                            tbl16.Hum = nil
                            v23.HRP = nil
                            v24.Ragdoll = nil
                        end

                        local function fn23()
                            if not tbl16 then
                                return
                            end
                            fn22()

                            if tbl16.InvConn then
                                tbl16.InvConn:Disconnect()
                            end

                            local vehicle = tbl16.Vehicle
                            local seat = tbl16.Seat

                            if vehicle then
                                tbl7.ToyAuraReserved[vehicle] = tbl16.Reserved

                                if tbl16.Type == "Train" then
                                    if seat and seat.Parent then
                                        seat.Transparency = tbl16.Transparency
                                        seat.CanCollide = tbl16.CanCollide
                                    end
                                else
                                    tbl12.DestroyToy(vehicle)
                                end
                            end

                            tbl16 = nil
                        end

                        local function fn24()
                            local character = localPlayer.Character
                            local n36 = 0
                            local v23 = nil
                            local v24, v25, v26, gucciType, ragdolled, object, v27, seat

                            while tbl8.GucciAntiGrab do
                                local exitTo = nil
                                local vehicle, root, flag13, fn25, flag14, now3, cFrame2, n37, connection, flag15, flag16, now4, flag17, parent2, v28, bodyPosition, random, parent3, seatPart, flag18, occupant, playerFromCharacter

                                while true do
                                    task.wait()
                                    v24, v25, v26 = tbl12.Char()
                                    gucciType = tbl9.GucciType

                                    if v24 ~= character then
                                        character = v24
                                        n36 = os.clock() + 1
                                    end

                                    if tbl16 and (tbl16.Type ~= gucciType or not tbl16.Vehicle.Parent or not tbl16.Seat.Parent or tbl16.Char ~= v24) then
                                        fn23()
                                    end

                                    if tbl8.GucciAntiGrab then
                                        ragdolled = v26 and v26:FindFirstChild("Ragdolled")

                                        if not (v25 and v26 and v26.Health > 0 and ragdolled) or isHeld.Value or ragdolled.Value then
                                            exitTo = 1
                                            break
                                        elseif not tbl16 then
                                            local seat2, v29, v30, flag19, flag20, parent4, parent5, fn26

                                            if gucciType == "Train" then
                                                object = train:FindFirstChild("Object")
                                                object = object and object:FindFirstChild("ObjectModel")
                                                seat2 = object and object:FindFirstChildWhichIsA("Seat")

                                                if not seat2 then
                                                    exitTo = 25
                                                    break
                                                else
                                                    v29 = tbl7.ToyAuraReserved[object]
                                                    v30 = nil
                                                    flag19 = not tbl8.GucciAntiGrab or tbl9.GucciType ~= gucciType or localPlayer.Character ~= v24

                                                    if flag19 then
                                                        flag20 = flag19
                                                    else
                                                        parent4 = object and object.Parent
                                                        parent5 = parent4 and seat2 and seat2.Parent
                                                        flag20 = not parent5
                                                    end

                                                    if flag20 then
                                                        exitTo = 26
                                                        break
                                                    else
                                                        tbl16 = {
                                                            Vehicle = object,
                                                            Seat = seat2,
                                                            Root = v30,
                                                            Char = v24,
                                                            Type = gucciType,
                                                            Reserved = v29,
                                                            Connections = {},
                                                            Transparency = seat2.Transparency,
                                                            CanCollide = seat2.CanCollide,
                                                        }

                                                        tbl7.ToyAuraReserved[object] = true
                                                        v23 = nil

                                                        if gucciType == "Train" then
                                                            v27 = tbl16
                                                            vehicle = v27.Vehicle
                                                            seat = v27.Seat
                                                            root = v27.Root
                                                            flag13 = seat.Occupant and seat.Occupant ~= v26

                                                            if flag13 then
                                                                exitTo = 32
                                                                break
                                                            else
                                                                fn25 = function()
                                                                    local flag21 = tbl16 == v27 and tbl8.GucciAntiGrab and tbl9.GucciType == gucciType and localPlayer.Character == v24 and vehicle.Parent and seat.Parent and v25.Parent and v26.Parent and v26.Health > 0 and not isHeld.Value and not ragdolled.Value

                                                                    if flag21 then
                                                                        flag21 = not (seat.Occupant and seat.Occupant ~= v26)
                                                                    end

                                                                    return flag21
                                                                end

                                                                v27.Hum = v26
                                                                v27.HRP = v25
                                                                v27.Jumping = v26:GetStateEnabled(Enum.HumanoidStateType.Jumping)
                                                                seat.Transparency = 1
                                                                seat.CanCollide = false
                                                                v26.Sit = false
                                                                flag14 = false

                                                                table.insert(v27.Connections, seat.ChildAdded:Connect(function(child)
                                                                    if tbl16 == v27 and child.Name == "SeatWeld" then
                                                                        child.Enabled = false
                                                                        child:Destroy()
                                                                        flag14 = true
                                                                    end
                                                                end))

                                                                table.insert(v27.Connections, v24.ChildAdded:Connect(function(child)
                                                                    if tbl16 == v27 and child:IsA("LocalScript") and child.Name:lower():find("control") then
                                                                        child.Enabled = false
                                                                        child:Destroy()
                                                                    end
                                                                end))

                                                                now3 = os.clock()
                                                                cFrame2 = v25.CFrame
                                                                n37 = nil
                                                                v27.Ragdoll = true
                                                                connection = nil

                                                                connection = RunService.Heartbeat:Connect(function()
                                                                    if not fn25() then
                                                                        connection:Disconnect()
                                                                    elseif n37 and os.clock() >= n37 then
                                                                        v27.Ragdoll = false
                                                                        tbl11.RagdollRemote:FireServer(v25, 0.15)
                                                                        connection:Disconnect()
                                                                    else
                                                                        tbl11.RagdollRemote:FireServer(v25, 0)
                                                                    end
                                                                end)

                                                                table.insert(v27.Connections, connection)
                                                                tbl11.RagdollRemote:FireServer(v25, 0)
                                                                task.wait()

                                                                if not fn25() then
                                                                    exitTo = 33
                                                                    break
                                                                else
                                                                    seat:Sit(v26)

                                                                    while true do
                                                                        task.wait()

                                                                        if not fn25() then
                                                                            break
                                                                        else
                                                                            flag15 = flag14 or os.clock() - now3 > 0.75
                                                                            if not flag15 then
                                                                                continue
                                                                            end
                                                                            break
                                                                        end
                                                                    end

                                                                    flag16 = not fn25() or not flag14

                                                                    if flag16 then
                                                                        exitTo = 34
                                                                        break
                                                                    else
                                                                        v26.Sit = false
                                                                        now4 = os.clock()
                                                                        n37 = now4 + 0.15

                                                                        if now4 < n36 then
                                                                            tbl12.Teleport(v25, cFrame2)
                                                                        end

                                                                        flag17 = gucciType ~= "Train" and root
                                                                        parent2 = flag17 and root.Parent

                                                                        if parent2 then
                                                                            v28 = root:IsDescendantOf(workspace.PlotItems)
                                                                            parent2 = v28 or tbl12.IsNetworkOwner(root) or tbl12.SNO(root)
                                                                        end

                                                                        if parent2 then
                                                                            if not fn25() then
                                                                                exitTo = 36
                                                                                break
                                                                            else
                                                                                bodyPosition = Instance.new("BodyPosition")
                                                                                bodyPosition.Name = "GucciBP"
                                                                                bodyPosition.D = 200
                                                                                bodyPosition.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
                                                                                random = math.random
                                                                                bodyPosition.Position = Vector3.new(math.random(-100000, 100000), 100000, random(-100000, 100000))
                                                                                v27.BP = bodyPosition
                                                                                vehicle.Name = "GucciRSC"
                                                                                bodyPosition.Parent = root
                                                                                v26:SetStateEnabled(Enum.HumanoidStateType.Jumping, true)

                                                                                while fn25() do
                                                                                    task.wait()
                                                                                end

                                                                                parent3 = v26.Parent
                                                                                seatPart = parent3 and v26.Health > 0 and v26.SeatPart
                                                                                flag18 = seatPart and v26.SeatPart ~= seat

                                                                                if flag18 then
                                                                                    fn18("You can't sit on other vehicles while in Gucci!", "Invincibility")
                                                                                end

                                                                                if tbl16 == v27 then
                                                                                    occupant = seat.Occupant
                                                                                    playerFromCharacter = occupant and occupant ~= v26 and getPlayerFromCharacter(occupant.Parent)

                                                                                    if playerFromCharacter then
                                                                                        fn18(playerFromCharacter.DisplayName .. " sat on your gucci!")
                                                                                    end

                                                                                    fn22()

                                                                                    if playerFromCharacter then
                                                                                        fn23()
                                                                                    end
                                                                                end

                                                                                fn21(v26)
                                                                                if tbl8.GucciAntiGrab then
                                                                                    continue
                                                                                end
                                                                            end
                                                                        else
                                                                            exitTo = 35
                                                                            break
                                                                        end
                                                                    end
                                                                end
                                                            end
                                                        else
                                                            fn26 = function(descendant)
                                                                if descendant:IsA("BasePart") then
                                                                    descendant.Transparency = 1
                                                                    descendant.CanCollide = false
                                                                elseif descendant:IsA("Decal") or descendant:IsA("Texture") then
                                                                    descendant.Transparency = 1
                                                                elseif descendant.Name == "ItemSpawnSound" then
                                                                    descendant:Destroy()
                                                                end
                                                            end

                                                            for _, v31 in object:GetDescendants() do
                                                                fn26(v31)
                                                            end

                                                            tbl16.InvConn = object.DescendantAdded:Connect(fn26)
                                                            v23 = nil
                                                            v27 = tbl16
                                                            vehicle = v27.Vehicle
                                                            seat = v27.Seat
                                                            root = v27.Root
                                                            flag13 = seat.Occupant and seat.Occupant ~= v26

                                                            if flag13 then
                                                                exitTo = 27
                                                                break
                                                            else
                                                                fn25 = function()
                                                                    local flag21 = tbl16 == v27 and tbl8.GucciAntiGrab and tbl9.GucciType == gucciType and localPlayer.Character == v24 and vehicle.Parent and seat.Parent and v25.Parent and v26.Parent and v26.Health > 0 and not isHeld.Value and not ragdolled.Value

                                                                    if flag21 then
                                                                        flag21 = not (seat.Occupant and seat.Occupant ~= v26)
                                                                    end

                                                                    return flag21
                                                                end

                                                                v27.Hum = v26
                                                                v27.HRP = v25
                                                                v27.Jumping = v26:GetStateEnabled(Enum.HumanoidStateType.Jumping)
                                                                seat.Transparency = 1
                                                                seat.CanCollide = false
                                                                v26.Sit = false
                                                                flag14 = false

                                                                table.insert(v27.Connections, seat.ChildAdded:Connect(function(child)
                                                                    if tbl16 == v27 and child.Name == "SeatWeld" then
                                                                        child.Enabled = false
                                                                        child:Destroy()
                                                                        flag14 = true
                                                                    end
                                                                end))

                                                                table.insert(v27.Connections, v24.ChildAdded:Connect(function(child)
                                                                    if tbl16 == v27 and child:IsA("LocalScript") and child.Name:lower():find("control") then
                                                                        child.Enabled = false
                                                                        child:Destroy()
                                                                    end
                                                                end))

                                                                now3 = os.clock()
                                                                cFrame2 = v25.CFrame
                                                                n37 = nil
                                                                v27.Ragdoll = true
                                                                connection = nil

                                                                connection = RunService.Heartbeat:Connect(function()
                                                                    if not fn25() then
                                                                        connection:Disconnect()
                                                                    elseif n37 and os.clock() >= n37 then
                                                                        v27.Ragdoll = false
                                                                        tbl11.RagdollRemote:FireServer(v25, 0.15)
                                                                        connection:Disconnect()
                                                                    else
                                                                        tbl11.RagdollRemote:FireServer(v25, 0)
                                                                    end
                                                                end)

                                                                table.insert(v27.Connections, connection)
                                                                tbl11.RagdollRemote:FireServer(v25, 0)
                                                                task.wait()

                                                                if not fn25() then
                                                                    exitTo = 28
                                                                    break
                                                                else
                                                                    seat:Sit(v26)

                                                                    while true do
                                                                        task.wait()

                                                                        if not fn25() then
                                                                            break
                                                                        else
                                                                            flag15 = flag14 or os.clock() - now3 > 0.75
                                                                            if not flag15 then
                                                                                continue
                                                                            end
                                                                            break
                                                                        end
                                                                    end

                                                                    flag16 = not fn25() or not flag14

                                                                    if flag16 then
                                                                        exitTo = 29
                                                                        break
                                                                    else
                                                                        v26.Sit = false
                                                                        now4 = os.clock()
                                                                        n37 = now4 + 0.15

                                                                        if now4 < n36 then
                                                                            tbl12.Teleport(v25, cFrame2)
                                                                        end

                                                                        flag17 = gucciType ~= "Train" and root
                                                                        parent2 = flag17 and root.Parent

                                                                        if parent2 then
                                                                            v28 = root:IsDescendantOf(workspace.PlotItems)
                                                                            parent2 = v28 or tbl12.IsNetworkOwner(root) or tbl12.SNO(root)
                                                                        end

                                                                        if parent2 then
                                                                            if not fn25() then
                                                                                exitTo = 31
                                                                                break
                                                                            else
                                                                                bodyPosition = Instance.new("BodyPosition")
                                                                                bodyPosition.Name = "GucciBP"
                                                                                bodyPosition.D = 200
                                                                                bodyPosition.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
                                                                                random = math.random
                                                                                bodyPosition.Position = Vector3.new(math.random(-100000, 100000), 100000, random(-100000, 100000))
                                                                                v27.BP = bodyPosition
                                                                                vehicle.Name = "GucciRSC"
                                                                                bodyPosition.Parent = root
                                                                                v26:SetStateEnabled(Enum.HumanoidStateType.Jumping, true)

                                                                                while fn25() do
                                                                                    task.wait()
                                                                                end

                                                                                parent3 = v26.Parent
                                                                                seatPart = parent3 and v26.Health > 0 and v26.SeatPart
                                                                                flag18 = seatPart and v26.SeatPart ~= seat

                                                                                if flag18 then
                                                                                    fn18("You can't sit on other vehicles while in Gucci!", "Invincibility")
                                                                                end

                                                                                if tbl16 == v27 then
                                                                                    occupant = seat.Occupant
                                                                                    playerFromCharacter = occupant and occupant ~= v26 and getPlayerFromCharacter(occupant.Parent)

                                                                                    if playerFromCharacter then
                                                                                        fn18(playerFromCharacter.DisplayName .. " sat on your gucci!")
                                                                                    end

                                                                                    fn22()

                                                                                    if playerFromCharacter then
                                                                                        fn23()
                                                                                    end
                                                                                end

                                                                                fn21(v26)
                                                                                if tbl8.GucciAntiGrab then
                                                                                    continue
                                                                                end
                                                                            end
                                                                        else
                                                                            exitTo = 30
                                                                            break
                                                                        end
                                                                    end
                                                                end
                                                            end
                                                        end
                                                    end
                                                end
                                            else
                                                object = tbl12.SpawnToy(gucciType, CFrame.new(100000, 500000, 0), 2, true)
                                                seat2 = object and object:WaitForChild("VehicleSeat", 1.25)
                                                v29 = nil

                                                if seat2 then
                                                    v30 = tbl12.FindNicePart(object)
                                                    v29 = nil
                                                    flag19 = not tbl8.GucciAntiGrab or tbl9.GucciType ~= gucciType or localPlayer.Character ~= v24

                                                    if flag19 then
                                                        flag20 = flag19
                                                    else
                                                        parent4 = object and object.Parent
                                                        parent5 = parent4 and seat2 and seat2.Parent
                                                        flag20 = not parent5
                                                    end

                                                    if flag20 then
                                                        exitTo = 14
                                                        break
                                                    else
                                                        tbl16 = {
                                                            Vehicle = object,
                                                            Seat = seat2,
                                                            Root = v30,
                                                            Char = v24,
                                                            Type = gucciType,
                                                            Reserved = v29,
                                                            Connections = {},
                                                            Transparency = seat2.Transparency,
                                                            CanCollide = seat2.CanCollide,
                                                        }

                                                        tbl7.ToyAuraReserved[object] = true
                                                        v23 = nil

                                                        if gucciType == "Train" then
                                                            v27 = tbl16
                                                            vehicle = v27.Vehicle
                                                            seat = v27.Seat
                                                            root = v27.Root
                                                            flag13 = seat.Occupant and seat.Occupant ~= v26

                                                            if flag13 then
                                                                exitTo = 20
                                                                break
                                                            else
                                                                fn25 = function()
                                                                    local flag21 = tbl16 == v27 and tbl8.GucciAntiGrab and tbl9.GucciType == gucciType and localPlayer.Character == v24 and vehicle.Parent and seat.Parent and v25.Parent and v26.Parent and v26.Health > 0 and not isHeld.Value and not ragdolled.Value

                                                                    if flag21 then
                                                                        flag21 = not (seat.Occupant and seat.Occupant ~= v26)
                                                                    end

                                                                    return flag21
                                                                end

                                                                v27.Hum = v26
                                                                v27.HRP = v25
                                                                v27.Jumping = v26:GetStateEnabled(Enum.HumanoidStateType.Jumping)
                                                                seat.Transparency = 1
                                                                seat.CanCollide = false
                                                                v26.Sit = false
                                                                flag14 = false

                                                                table.insert(v27.Connections, seat.ChildAdded:Connect(function(child)
                                                                    if tbl16 == v27 and child.Name == "SeatWeld" then
                                                                        child.Enabled = false
                                                                        child:Destroy()
                                                                        flag14 = true
                                                                    end
                                                                end))

                                                                table.insert(v27.Connections, v24.ChildAdded:Connect(function(child)
                                                                    if tbl16 == v27 and child:IsA("LocalScript") and child.Name:lower():find("control") then
                                                                        child.Enabled = false
                                                                        child:Destroy()
                                                                    end
                                                                end))

                                                                now3 = os.clock()
                                                                cFrame2 = v25.CFrame
                                                                n37 = nil
                                                                v27.Ragdoll = true
                                                                connection = nil

                                                                connection = RunService.Heartbeat:Connect(function()
                                                                    if not fn25() then
                                                                        connection:Disconnect()
                                                                    elseif n37 and os.clock() >= n37 then
                                                                        v27.Ragdoll = false
                                                                        tbl11.RagdollRemote:FireServer(v25, 0.15)
                                                                        connection:Disconnect()
                                                                    else
                                                                        tbl11.RagdollRemote:FireServer(v25, 0)
                                                                    end
                                                                end)

                                                                table.insert(v27.Connections, connection)
                                                                tbl11.RagdollRemote:FireServer(v25, 0)
                                                                task.wait()

                                                                if not fn25() then
                                                                    exitTo = 21
                                                                    break
                                                                else
                                                                    seat:Sit(v26)

                                                                    while true do
                                                                        task.wait()

                                                                        if not fn25() then
                                                                            break
                                                                        else
                                                                            flag15 = flag14 or os.clock() - now3 > 0.75
                                                                            if not flag15 then
                                                                                continue
                                                                            end
                                                                            break
                                                                        end
                                                                    end

                                                                    flag16 = not fn25() or not flag14

                                                                    if flag16 then
                                                                        exitTo = 22
                                                                        break
                                                                    else
                                                                        v26.Sit = false
                                                                        now4 = os.clock()
                                                                        n37 = now4 + 0.15

                                                                        if now4 < n36 then
                                                                            tbl12.Teleport(v25, cFrame2)
                                                                        end

                                                                        flag17 = gucciType ~= "Train" and root
                                                                        parent2 = flag17 and root.Parent

                                                                        if parent2 then
                                                                            v28 = root:IsDescendantOf(workspace.PlotItems)
                                                                            parent2 = v28 or tbl12.IsNetworkOwner(root) or tbl12.SNO(root)
                                                                        end

                                                                        if parent2 then
                                                                            if not fn25() then
                                                                                exitTo = 24
                                                                                break
                                                                            else
                                                                                bodyPosition = Instance.new("BodyPosition")
                                                                                bodyPosition.Name = "GucciBP"
                                                                                bodyPosition.D = 200
                                                                                bodyPosition.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
                                                                                random = math.random
                                                                                bodyPosition.Position = Vector3.new(math.random(-100000, 100000), 100000, random(-100000, 100000))
                                                                                v27.BP = bodyPosition
                                                                                vehicle.Name = "GucciRSC"
                                                                                bodyPosition.Parent = root
                                                                                v26:SetStateEnabled(Enum.HumanoidStateType.Jumping, true)

                                                                                while fn25() do
                                                                                    task.wait()
                                                                                end

                                                                                parent3 = v26.Parent
                                                                                seatPart = parent3 and v26.Health > 0 and v26.SeatPart
                                                                                flag18 = seatPart and v26.SeatPart ~= seat

                                                                                if flag18 then
                                                                                    fn18("You can't sit on other vehicles while in Gucci!", "Invincibility")
                                                                                end

                                                                                if tbl16 == v27 then
                                                                                    occupant = seat.Occupant
                                                                                    playerFromCharacter = occupant and occupant ~= v26 and getPlayerFromCharacter(occupant.Parent)

                                                                                    if playerFromCharacter then
                                                                                        fn18(playerFromCharacter.DisplayName .. " sat on your gucci!")
                                                                                    end

                                                                                    fn22()

                                                                                    if playerFromCharacter then
                                                                                        fn23()
                                                                                    end
                                                                                end

                                                                                fn21(v26)
                                                                                if tbl8.GucciAntiGrab then
                                                                                    continue
                                                                                end
                                                                            end
                                                                        else
                                                                            exitTo = 23
                                                                            break
                                                                        end
                                                                    end
                                                                end
                                                            end
                                                        else
                                                            fn26 = function(arg)
                                                                if arg:IsA("BasePart") then
                                                                    arg.Transparency = 1
                                                                    arg.CanCollide = false
                                                                elseif arg:IsA("Decal") or arg:IsA("Texture") then
                                                                    arg.Transparency = 1
                                                                elseif arg.Name == "ItemSpawnSound" then
                                                                    arg:Destroy()
                                                                end
                                                            end

                                                            for _, v31 in object:GetDescendants() do
                                                                fn26(v31)
                                                            end

                                                            tbl16.InvConn = object.DescendantAdded:Connect(fn26)
                                                            v23 = nil
                                                            v27 = tbl16
                                                            vehicle = v27.Vehicle
                                                            seat = v27.Seat
                                                            root = v27.Root
                                                            flag13 = seat.Occupant and seat.Occupant ~= v26

                                                            if flag13 then
                                                                exitTo = 15
                                                                break
                                                            else
                                                                fn25 = function()
                                                                    local flag21 = tbl16 == v27 and tbl8.GucciAntiGrab and tbl9.GucciType == gucciType and localPlayer.Character == v24 and vehicle.Parent and seat.Parent and v25.Parent and v26.Parent and v26.Health > 0 and not isHeld.Value and not ragdolled.Value

                                                                    if flag21 then
                                                                        flag21 = not (seat.Occupant and seat.Occupant ~= v26)
                                                                    end

                                                                    return flag21
                                                                end

                                                                v27.Hum = v26
                                                                v27.HRP = v25
                                                                v27.Jumping = v26:GetStateEnabled(Enum.HumanoidStateType.Jumping)
                                                                seat.Transparency = 1
                                                                seat.CanCollide = false
                                                                v26.Sit = false
                                                                flag14 = false

                                                                table.insert(v27.Connections, seat.ChildAdded:Connect(function(child)
                                                                    if tbl16 == v27 and child.Name == "SeatWeld" then
                                                                        child.Enabled = false
                                                                        child:Destroy()
                                                                        flag14 = true
                                                                    end
                                                                end))

                                                                table.insert(v27.Connections, v24.ChildAdded:Connect(function(child)
                                                                    if tbl16 == v27 and child:IsA("LocalScript") and child.Name:lower():find("control") then
                                                                        child.Enabled = false
                                                                        child:Destroy()
                                                                    end
                                                                end))

                                                                now3 = os.clock()
                                                                cFrame2 = v25.CFrame
                                                                n37 = nil
                                                                v27.Ragdoll = true
                                                                connection = nil

                                                                connection = RunService.Heartbeat:Connect(function()
                                                                    if not fn25() then
                                                                        connection:Disconnect()
                                                                    elseif n37 and os.clock() >= n37 then
                                                                        v27.Ragdoll = false
                                                                        tbl11.RagdollRemote:FireServer(v25, 0.15)
                                                                        connection:Disconnect()
                                                                    else
                                                                        tbl11.RagdollRemote:FireServer(v25, 0)
                                                                    end
                                                                end)

                                                                table.insert(v27.Connections, connection)
                                                                tbl11.RagdollRemote:FireServer(v25, 0)
                                                                task.wait()

                                                                if not fn25() then
                                                                    exitTo = 16
                                                                    break
                                                                else
                                                                    seat:Sit(v26)

                                                                    while true do
                                                                        task.wait()

                                                                        if not fn25() then
                                                                            break
                                                                        else
                                                                            flag15 = flag14 or os.clock() - now3 > 0.75
                                                                            if not flag15 then
                                                                                continue
                                                                            end
                                                                            break
                                                                        end
                                                                    end

                                                                    flag16 = not fn25() or not flag14

                                                                    if flag16 then
                                                                        exitTo = 17
                                                                        break
                                                                    else
                                                                        v26.Sit = false
                                                                        now4 = os.clock()
                                                                        n37 = now4 + 0.15

                                                                        if now4 < n36 then
                                                                            tbl12.Teleport(v25, cFrame2)
                                                                        end

                                                                        flag17 = gucciType ~= "Train" and root
                                                                        parent2 = flag17 and root.Parent

                                                                        if parent2 then
                                                                            v28 = root:IsDescendantOf(workspace.PlotItems)
                                                                            parent2 = v28 or tbl12.IsNetworkOwner(root) or tbl12.SNO(root)
                                                                        end

                                                                        if parent2 then
                                                                            if not fn25() then
                                                                                exitTo = 19
                                                                                break
                                                                            else
                                                                                bodyPosition = Instance.new("BodyPosition")
                                                                                bodyPosition.Name = "GucciBP"
                                                                                bodyPosition.D = 200
                                                                                bodyPosition.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
                                                                                random = math.random
                                                                                bodyPosition.Position = Vector3.new(math.random(-100000, 100000), 100000, random(-100000, 100000))
                                                                                v27.BP = bodyPosition
                                                                                vehicle.Name = "GucciRSC"
                                                                                bodyPosition.Parent = root
                                                                                v26:SetStateEnabled(Enum.HumanoidStateType.Jumping, true)

                                                                                while fn25() do
                                                                                    task.wait()
                                                                                end

                                                                                parent3 = v26.Parent
                                                                                seatPart = parent3 and v26.Health > 0 and v26.SeatPart
                                                                                flag18 = seatPart and v26.SeatPart ~= seat

                                                                                if flag18 then
                                                                                    fn18("You can't sit on other vehicles while in Gucci!", "Invincibility")
                                                                                end

                                                                                if tbl16 == v27 then
                                                                                    occupant = seat.Occupant
                                                                                    playerFromCharacter = occupant and occupant ~= v26 and getPlayerFromCharacter(occupant.Parent)

                                                                                    if playerFromCharacter then
                                                                                        fn18(playerFromCharacter.DisplayName .. " sat on your gucci!")
                                                                                    end

                                                                                    fn22()

                                                                                    if playerFromCharacter then
                                                                                        fn23()
                                                                                    end
                                                                                end

                                                                                fn21(v26)
                                                                                if tbl8.GucciAntiGrab then
                                                                                    continue
                                                                                end
                                                                            end
                                                                        else
                                                                            exitTo = 18
                                                                            break
                                                                        end
                                                                    end
                                                                end
                                                            end
                                                        end
                                                    end
                                                else
                                                    v30 = seat2
                                                    flag19 = not tbl8.GucciAntiGrab or tbl9.GucciType ~= gucciType or localPlayer.Character ~= v24

                                                    if flag19 then
                                                        flag20 = flag19
                                                    else
                                                        parent4 = object and object.Parent
                                                        parent5 = parent4 and seat2 and seat2.Parent
                                                        flag20 = not parent5
                                                    end

                                                    if flag20 then
                                                        exitTo = 3
                                                        break
                                                    else
                                                        tbl16 = {
                                                            Vehicle = object,
                                                            Seat = seat2,
                                                            Root = v30,
                                                            Char = v24,
                                                            Type = gucciType,
                                                            Reserved = v29,
                                                            Connections = {},
                                                            Transparency = seat2.Transparency,
                                                            CanCollide = seat2.CanCollide,
                                                        }

                                                        tbl7.ToyAuraReserved[object] = true
                                                        v23 = nil

                                                        if gucciType == "Train" then
                                                            v27 = tbl16
                                                            vehicle = v27.Vehicle
                                                            seat = v27.Seat
                                                            root = v27.Root
                                                            flag13 = seat.Occupant and seat.Occupant ~= v26

                                                            if flag13 then
                                                                exitTo = 9
                                                                break
                                                            else
                                                                fn25 = function()
                                                                    local flag21 = tbl16 == v27 and tbl8.GucciAntiGrab and tbl9.GucciType == gucciType and localPlayer.Character == v24 and vehicle.Parent and seat.Parent and v25.Parent and v26.Parent and v26.Health > 0 and not isHeld.Value and not ragdolled.Value

                                                                    if flag21 then
                                                                        flag21 = not (seat.Occupant and seat.Occupant ~= v26)
                                                                    end

                                                                    return flag21
                                                                end

                                                                v27.Hum = v26
                                                                v27.HRP = v25
                                                                v27.Jumping = v26:GetStateEnabled(Enum.HumanoidStateType.Jumping)
                                                                seat.Transparency = 1
                                                                seat.CanCollide = false
                                                                v26.Sit = false
                                                                flag14 = false

                                                                table.insert(v27.Connections, seat.ChildAdded:Connect(function(child)
                                                                    if tbl16 == v27 and child.Name == "SeatWeld" then
                                                                        child.Enabled = false
                                                                        child:Destroy()
                                                                        flag14 = true
                                                                    end
                                                                end))

                                                                table.insert(v27.Connections, v24.ChildAdded:Connect(function(child)
                                                                    if tbl16 == v27 and child:IsA("LocalScript") and child.Name:lower():find("control") then
                                                                        child.Enabled = false
                                                                        child:Destroy()
                                                                    end
                                                                end))

                                                                now3 = os.clock()
                                                                cFrame2 = v25.CFrame
                                                                n37 = nil
                                                                v27.Ragdoll = true
                                                                connection = nil

                                                                connection = RunService.Heartbeat:Connect(function()
                                                                    if not fn25() then
                                                                        connection:Disconnect()
                                                                    elseif n37 and os.clock() >= n37 then
                                                                        v27.Ragdoll = false
                                                                        tbl11.RagdollRemote:FireServer(v25, 0.15)
                                                                        connection:Disconnect()
                                                                    else
                                                                        tbl11.RagdollRemote:FireServer(v25, 0)
                                                                    end
                                                                end)

                                                                table.insert(v27.Connections, connection)
                                                                tbl11.RagdollRemote:FireServer(v25, 0)
                                                                task.wait()

                                                                if not fn25() then
                                                                    exitTo = 10
                                                                    break
                                                                else
                                                                    seat:Sit(v26)

                                                                    while true do
                                                                        task.wait()

                                                                        if not fn25() then
                                                                            break
                                                                        else
                                                                            flag15 = flag14 or os.clock() - now3 > 0.75
                                                                            if not flag15 then
                                                                                continue
                                                                            end
                                                                            break
                                                                        end
                                                                    end

                                                                    flag16 = not fn25() or not flag14

                                                                    if flag16 then
                                                                        exitTo = 11
                                                                        break
                                                                    else
                                                                        v26.Sit = false
                                                                        now4 = os.clock()
                                                                        n37 = now4 + 0.15

                                                                        if now4 < n36 then
                                                                            tbl12.Teleport(v25, cFrame2)
                                                                        end

                                                                        flag17 = gucciType ~= "Train" and root
                                                                        parent2 = flag17 and root.Parent

                                                                        if parent2 then
                                                                            v28 = root:IsDescendantOf(workspace.PlotItems)
                                                                            parent2 = v28 or tbl12.IsNetworkOwner(root) or tbl12.SNO(root)
                                                                        end

                                                                        if parent2 then
                                                                            if not fn25() then
                                                                                exitTo = 13
                                                                                break
                                                                            else
                                                                                bodyPosition = Instance.new("BodyPosition")
                                                                                bodyPosition.Name = "GucciBP"
                                                                                bodyPosition.D = 200
                                                                                bodyPosition.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
                                                                                random = math.random
                                                                                bodyPosition.Position = Vector3.new(math.random(-100000, 100000), 100000, random(-100000, 100000))
                                                                                v27.BP = bodyPosition
                                                                                vehicle.Name = "GucciRSC"
                                                                                bodyPosition.Parent = root
                                                                                v26:SetStateEnabled(Enum.HumanoidStateType.Jumping, true)

                                                                                while fn25() do
                                                                                    task.wait()
                                                                                end

                                                                                parent3 = v26.Parent
                                                                                seatPart = parent3 and v26.Health > 0 and v26.SeatPart
                                                                                flag18 = seatPart and v26.SeatPart ~= seat

                                                                                if flag18 then
                                                                                    fn18("You can't sit on other vehicles while in Gucci!", "Invincibility")
                                                                                end

                                                                                if tbl16 == v27 then
                                                                                    occupant = seat.Occupant
                                                                                    playerFromCharacter = occupant and occupant ~= v26 and getPlayerFromCharacter(occupant.Parent)

                                                                                    if playerFromCharacter then
                                                                                        fn18(playerFromCharacter.DisplayName .. " sat on your gucci!")
                                                                                    end

                                                                                    fn22()

                                                                                    if playerFromCharacter then
                                                                                        fn23()
                                                                                    end
                                                                                end

                                                                                fn21(v26)
                                                                                if tbl8.GucciAntiGrab then
                                                                                    continue
                                                                                end
                                                                            end
                                                                        else
                                                                            exitTo = 12
                                                                            break
                                                                        end
                                                                    end
                                                                end
                                                            end
                                                        else
                                                            fn26 = function(arg)
                                                                if arg:IsA("BasePart") then
                                                                    arg.Transparency = 1
                                                                    arg.CanCollide = false
                                                                elseif arg:IsA("Decal") or arg:IsA("Texture") then
                                                                    arg.Transparency = 1
                                                                elseif arg.Name == "ItemSpawnSound" then
                                                                    arg:Destroy()
                                                                end
                                                            end

                                                            for _, v31 in object:GetDescendants() do
                                                                fn26(v31)
                                                            end

                                                            tbl16.InvConn = object.DescendantAdded:Connect(fn26)
                                                            v23 = nil
                                                            v27 = tbl16
                                                            vehicle = v27.Vehicle
                                                            seat = v27.Seat
                                                            root = v27.Root
                                                            flag13 = seat.Occupant and seat.Occupant ~= v26

                                                            if flag13 then
                                                                exitTo = 4
                                                                break
                                                            else
                                                                fn25 = function()
                                                                    local flag21 = tbl16 == v27 and tbl8.GucciAntiGrab and tbl9.GucciType == gucciType and localPlayer.Character == v24 and vehicle.Parent and seat.Parent and v25.Parent and v26.Parent and v26.Health > 0 and not isHeld.Value and not ragdolled.Value

                                                                    if flag21 then
                                                                        flag21 = not (seat.Occupant and seat.Occupant ~= v26)
                                                                    end

                                                                    return flag21
                                                                end

                                                                v27.Hum = v26
                                                                v27.HRP = v25
                                                                v27.Jumping = v26:GetStateEnabled(Enum.HumanoidStateType.Jumping)
                                                                seat.Transparency = 1
                                                                seat.CanCollide = false
                                                                v26.Sit = false
                                                                flag14 = false

                                                                table.insert(v27.Connections, seat.ChildAdded:Connect(function(child)
                                                                    if tbl16 == v27 and child.Name == "SeatWeld" then
                                                                        child.Enabled = false
                                                                        child:Destroy()
                                                                        flag14 = true
                                                                    end
                                                                end))

                                                                table.insert(v27.Connections, v24.ChildAdded:Connect(function(child)
                                                                    if tbl16 == v27 and child:IsA("LocalScript") and child.Name:lower():find("control") then
                                                                        child.Enabled = false
                                                                        child:Destroy()
                                                                    end
                                                                end))

                                                                now3 = os.clock()
                                                                cFrame2 = v25.CFrame
                                                                n37 = nil
                                                                v27.Ragdoll = true
                                                                connection = nil

                                                                connection = RunService.Heartbeat:Connect(function()
                                                                    if not fn25() then
                                                                        connection:Disconnect()
                                                                    elseif n37 and os.clock() >= n37 then
                                                                        v27.Ragdoll = false
                                                                        tbl11.RagdollRemote:FireServer(v25, 0.15)
                                                                        connection:Disconnect()
                                                                    else
                                                                        tbl11.RagdollRemote:FireServer(v25, 0)
                                                                    end
                                                                end)

                                                                table.insert(v27.Connections, connection)
                                                                tbl11.RagdollRemote:FireServer(v25, 0)
                                                                task.wait()

                                                                if not fn25() then
                                                                    exitTo = 5
                                                                    break
                                                                else
                                                                    seat:Sit(v26)

                                                                    while true do
                                                                        task.wait()

                                                                        if not fn25() then
                                                                            break
                                                                        else
                                                                            flag15 = flag14 or os.clock() - now3 > 0.75
                                                                            if not flag15 then
                                                                                continue
                                                                            end
                                                                            break
                                                                        end
                                                                    end

                                                                    flag16 = not fn25() or not flag14

                                                                    if flag16 then
                                                                        exitTo = 6
                                                                        break
                                                                    else
                                                                        v26.Sit = false
                                                                        now4 = os.clock()
                                                                        n37 = now4 + 0.15

                                                                        if now4 < n36 then
                                                                            tbl12.Teleport(v25, cFrame2)
                                                                        end

                                                                        flag17 = gucciType ~= "Train" and root
                                                                        parent2 = flag17 and root.Parent

                                                                        if parent2 then
                                                                            v28 = root:IsDescendantOf(workspace.PlotItems)
                                                                            parent2 = v28 or tbl12.IsNetworkOwner(root) or tbl12.SNO(root)
                                                                        end

                                                                        if parent2 then
                                                                            if not fn25() then
                                                                                exitTo = 8
                                                                                break
                                                                            else
                                                                                bodyPosition = Instance.new("BodyPosition")
                                                                                bodyPosition.Name = "GucciBP"
                                                                                bodyPosition.D = 200
                                                                                bodyPosition.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
                                                                                random = math.random
                                                                                bodyPosition.Position = Vector3.new(math.random(-100000, 100000), 100000, random(-100000, 100000))
                                                                                v27.BP = bodyPosition
                                                                                vehicle.Name = "GucciRSC"
                                                                                bodyPosition.Parent = root
                                                                                v26:SetStateEnabled(Enum.HumanoidStateType.Jumping, true)

                                                                                while fn25() do
                                                                                    task.wait()
                                                                                end

                                                                                parent3 = v26.Parent
                                                                                seatPart = parent3 and v26.Health > 0 and v26.SeatPart
                                                                                flag18 = seatPart and v26.SeatPart ~= seat

                                                                                if flag18 then
                                                                                    fn18("You can't sit on other vehicles while in Gucci!", "Invincibility")
                                                                                end

                                                                                if tbl16 == v27 then
                                                                                    occupant = seat.Occupant
                                                                                    playerFromCharacter = occupant and occupant ~= v26 and getPlayerFromCharacter(occupant.Parent)

                                                                                    if playerFromCharacter then
                                                                                        fn18(playerFromCharacter.DisplayName .. " sat on your gucci!")
                                                                                    end

                                                                                    fn22()

                                                                                    if playerFromCharacter then
                                                                                        fn23()
                                                                                    end
                                                                                end

                                                                                fn21(v26)
                                                                                if tbl8.GucciAntiGrab then
                                                                                    continue
                                                                                end
                                                                            end
                                                                        else
                                                                            exitTo = 7
                                                                            break
                                                                        end
                                                                    end
                                                                end
                                                            end
                                                        end
                                                    end
                                                end
                                            end
                                        else
                                            exitTo = 2
                                            break
                                        end
                                    end

                                    break
                                end

                                if exitTo == 1 then
                                    continue
                                else
                                    local flag19, flag20

                                    if exitTo == 2 then
                                        v27 = tbl16
                                        vehicle = v27.Vehicle
                                        seat = v27.Seat
                                        root = v27.Root
                                        flag13 = seat.Occupant and seat.Occupant ~= v26

                                        if flag13 then
                                            fn23()
                                        else
                                            fn25 = function()
                                                local flag21 = tbl16 == v27 and tbl8.GucciAntiGrab and tbl9.GucciType == gucciType and localPlayer.Character == v24 and vehicle.Parent and seat.Parent and v25.Parent and v26.Parent and v26.Health > 0 and not isHeld.Value and not ragdolled.Value

                                                if flag21 then
                                                    flag21 = not (seat.Occupant and seat.Occupant ~= v26)
                                                end

                                                return flag21
                                            end

                                            v27.Hum = v26
                                            v27.HRP = v25
                                            v27.Jumping = v26:GetStateEnabled(Enum.HumanoidStateType.Jumping)
                                            seat.Transparency = 1
                                            seat.CanCollide = false
                                            v26.Sit = false
                                            flag14 = false

                                            table.insert(v27.Connections, seat.ChildAdded:Connect(function(child)
                                                if tbl16 == v27 and child.Name == "SeatWeld" then
                                                    child.Enabled = false
                                                    child:Destroy()
                                                    flag14 = true
                                                end
                                            end))

                                            table.insert(v27.Connections, v24.ChildAdded:Connect(function(child)
                                                if tbl16 == v27 and child:IsA("LocalScript") and child.Name:lower():find("control") then
                                                    child.Enabled = false
                                                    child:Destroy()
                                                end
                                            end))

                                            now3 = os.clock()
                                            cFrame2 = v25.CFrame
                                            n37 = nil
                                            v27.Ragdoll = true
                                            connection = nil

                                            connection = RunService.Heartbeat:Connect(function()
                                                if not fn25() then
                                                    connection:Disconnect()
                                                elseif n37 and os.clock() >= n37 then
                                                    v27.Ragdoll = false
                                                    tbl11.RagdollRemote:FireServer(v25, 0.15)
                                                    connection:Disconnect()
                                                else
                                                    tbl11.RagdollRemote:FireServer(v25, 0)
                                                end
                                            end)

                                            table.insert(v27.Connections, connection)
                                            tbl11.RagdollRemote:FireServer(v25, 0)
                                            task.wait()

                                            if not fn25() then
                                                if tbl16 == v27 then
                                                    fn22()
                                                end

                                                fn21(v26)
                                            else
                                                seat:Sit(v26)

                                                while true do
                                                    task.wait()

                                                    if not fn25() then
                                                        break
                                                    else
                                                        flag15 = flag14 or os.clock() - now3 > 0.75
                                                        if not flag15 then
                                                            continue
                                                        end
                                                        break
                                                    end
                                                end

                                                flag16 = not fn25() or not flag14

                                                if flag16 then
                                                    flag19 = v26.Sit and seat.Occupant == v26
                                                    flag20 = not flag19

                                                    if tbl16 == v27 then
                                                        fn23()
                                                    end

                                                    if flag20 then
                                                        fn21(v26)
                                                    end
                                                else
                                                    v26.Sit = false
                                                    now4 = os.clock()
                                                    n37 = now4 + 0.15

                                                    if now4 < n36 then
                                                        tbl12.Teleport(v25, cFrame2)
                                                    end

                                                    flag17 = gucciType ~= "Train" and root
                                                    parent2 = flag17 and root.Parent

                                                    if parent2 then
                                                        v28 = root:IsDescendantOf(workspace.PlotItems)
                                                        parent2 = v28 or tbl12.IsNetworkOwner(root) or tbl12.SNO(root)
                                                    end

                                                    if parent2 then
                                                        if not fn25() then
                                                            if tbl16 == v27 then
                                                                fn23()
                                                            end

                                                            fn21(v26)
                                                        else
                                                            bodyPosition = Instance.new("BodyPosition")
                                                            bodyPosition.Name = "GucciBP"
                                                            bodyPosition.D = 200
                                                            bodyPosition.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
                                                            random = math.random
                                                            bodyPosition.Position = Vector3.new(math.random(-100000, 100000), 100000, random(-100000, 100000))
                                                            v27.BP = bodyPosition
                                                            vehicle.Name = "GucciRSC"
                                                            bodyPosition.Parent = root
                                                            v26:SetStateEnabled(Enum.HumanoidStateType.Jumping, true)

                                                            while fn25() do
                                                                task.wait()
                                                            end

                                                            parent3 = v26.Parent
                                                            seatPart = parent3 and v26.Health > 0 and v26.SeatPart
                                                            flag18 = seatPart and v26.SeatPart ~= seat

                                                            if flag18 then
                                                                fn18("You can't sit on other vehicles while in Gucci!", "Invincibility")
                                                            end

                                                            if tbl16 == v27 then
                                                                occupant = seat.Occupant
                                                                playerFromCharacter = occupant and occupant ~= v26 and getPlayerFromCharacter(occupant.Parent)

                                                                if playerFromCharacter then
                                                                    fn18(playerFromCharacter.DisplayName .. " sat on your gucci!")
                                                                end

                                                                fn22()

                                                                if playerFromCharacter then
                                                                    fn23()
                                                                end
                                                            end

                                                            fn21(v26)
                                                        end
                                                    else
                                                        v26:SetStateEnabled(Enum.HumanoidStateType.Jumping, true)

                                                        while fn25() do
                                                            task.wait()
                                                        end

                                                        parent3 = v26.Parent
                                                        seatPart = parent3 and v26.Health > 0 and v26.SeatPart
                                                        flag18 = seatPart and v26.SeatPart ~= seat

                                                        if flag18 then
                                                            fn18("You can't sit on other vehicles while in Gucci!", "Invincibility")
                                                        end

                                                        if tbl16 == v27 then
                                                            occupant = seat.Occupant
                                                            playerFromCharacter = occupant and occupant ~= v26 and getPlayerFromCharacter(occupant.Parent)

                                                            if playerFromCharacter then
                                                                fn18(playerFromCharacter.DisplayName .. " sat on your gucci!")
                                                            end

                                                            fn22()

                                                            if playerFromCharacter then
                                                                fn23()
                                                            end
                                                        end

                                                        fn21(v26)
                                                    end
                                                end
                                            end
                                        end

                                        continue
                                    else
                                        local flag21

                                        if exitTo == 3 then
                                            flag21 = object and gucciType ~= "Train"

                                            if flag21 then
                                                tbl7.ToyAuraReserved[object] = nil
                                                tbl12.DestroyToy(object)
                                            end

                                            continue
                                        elseif exitTo == 4 then
                                            fn23()
                                            continue
                                        elseif exitTo == 5 then
                                            if tbl16 == v27 then
                                                fn22()
                                            end

                                            fn21(v26)
                                            continue
                                        elseif exitTo == 6 then
                                            flag19 = v26.Sit and seat.Occupant == v26
                                            flag20 = not flag19

                                            if tbl16 == v27 then
                                                fn23()
                                            end

                                            if flag20 then
                                                fn21(v26)
                                            end

                                            continue
                                        elseif exitTo == 7 then
                                            v26:SetStateEnabled(Enum.HumanoidStateType.Jumping, true)

                                            while fn25() do
                                                task.wait()
                                            end

                                            parent3 = v26.Parent
                                            seatPart = parent3 and v26.Health > 0 and v26.SeatPart
                                            flag18 = seatPart and v26.SeatPart ~= seat

                                            if flag18 then
                                                fn18("You can't sit on other vehicles while in Gucci!", "Invincibility")
                                            end

                                            if tbl16 == v27 then
                                                occupant = seat.Occupant
                                                playerFromCharacter = occupant and occupant ~= v26 and getPlayerFromCharacter(occupant.Parent)

                                                if playerFromCharacter then
                                                    fn18(playerFromCharacter.DisplayName .. " sat on your gucci!")
                                                end

                                                fn22()

                                                if playerFromCharacter then
                                                    fn23()
                                                end
                                            end

                                            fn21(v26)
                                            continue
                                        elseif exitTo == 8 then
                                            if tbl16 == v27 then
                                                fn23()
                                            end

                                            fn21(v26)
                                            continue
                                        elseif exitTo == 9 then
                                            fn23()
                                            continue
                                        elseif exitTo == 10 then
                                            if tbl16 == v27 then
                                                fn22()
                                            end

                                            fn21(v26)
                                            continue
                                        elseif exitTo == 11 then
                                            flag19 = v26.Sit and seat.Occupant == v26
                                            flag20 = not flag19

                                            if tbl16 == v27 then
                                                fn23()
                                            end

                                            if flag20 then
                                                fn21(v26)
                                            end

                                            continue
                                        elseif exitTo == 12 then
                                            v26:SetStateEnabled(Enum.HumanoidStateType.Jumping, true)

                                            while fn25() do
                                                task.wait()
                                            end

                                            parent3 = v26.Parent
                                            seatPart = parent3 and v26.Health > 0 and v26.SeatPart
                                            flag18 = seatPart and v26.SeatPart ~= seat

                                            if flag18 then
                                                fn18("You can't sit on other vehicles while in Gucci!", "Invincibility")
                                            end

                                            if tbl16 == v27 then
                                                occupant = seat.Occupant
                                                playerFromCharacter = occupant and occupant ~= v26 and getPlayerFromCharacter(occupant.Parent)

                                                if playerFromCharacter then
                                                    fn18(playerFromCharacter.DisplayName .. " sat on your gucci!")
                                                end

                                                fn22()

                                                if playerFromCharacter then
                                                    fn23()
                                                end
                                            end

                                            fn21(v26)
                                            continue
                                        elseif exitTo == 13 then
                                            if tbl16 == v27 then
                                                fn23()
                                            end

                                            fn21(v26)
                                            continue
                                        elseif exitTo == 14 then
                                            flag21 = object and gucciType ~= "Train"

                                            if flag21 then
                                                tbl7.ToyAuraReserved[object] = nil
                                                tbl12.DestroyToy(object)
                                            end

                                            continue
                                        elseif exitTo == 15 then
                                            fn23()
                                            continue
                                        elseif exitTo == 16 then
                                            if tbl16 == v27 then
                                                fn22()
                                            end

                                            fn21(v26)
                                            continue
                                        elseif exitTo == 17 then
                                            flag19 = v26.Sit and seat.Occupant == v26
                                            flag20 = not flag19

                                            if tbl16 == v27 then
                                                fn23()
                                            end

                                            if flag20 then
                                                fn21(v26)
                                            end

                                            continue
                                        elseif exitTo == 18 then
                                            v26:SetStateEnabled(Enum.HumanoidStateType.Jumping, true)

                                            while fn25() do
                                                task.wait()
                                            end

                                            parent3 = v26.Parent
                                            seatPart = parent3 and v26.Health > 0 and v26.SeatPart
                                            flag18 = seatPart and v26.SeatPart ~= seat

                                            if flag18 then
                                                fn18("You can't sit on other vehicles while in Gucci!", "Invincibility")
                                            end

                                            if tbl16 == v27 then
                                                occupant = seat.Occupant
                                                playerFromCharacter = occupant and occupant ~= v26 and getPlayerFromCharacter(occupant.Parent)

                                                if playerFromCharacter then
                                                    fn18(playerFromCharacter.DisplayName .. " sat on your gucci!")
                                                end

                                                fn22()

                                                if playerFromCharacter then
                                                    fn23()
                                                end
                                            end

                                            fn21(v26)
                                            continue
                                        elseif exitTo == 19 then
                                            if tbl16 == v27 then
                                                fn23()
                                            end

                                            fn21(v26)
                                            continue
                                        elseif exitTo == 20 then
                                            fn23()
                                            continue
                                        elseif exitTo == 21 then
                                            if tbl16 == v27 then
                                                fn22()
                                            end

                                            fn21(v26)
                                            continue
                                        elseif exitTo == 22 then
                                            flag19 = v26.Sit and seat.Occupant == v26
                                            flag20 = not flag19

                                            if tbl16 == v27 then
                                                fn23()
                                            end

                                            if flag20 then
                                                fn21(v26)
                                            end

                                            continue
                                        elseif exitTo == 23 then
                                            v26:SetStateEnabled(Enum.HumanoidStateType.Jumping, true)

                                            while fn25() do
                                                task.wait()
                                            end

                                            parent3 = v26.Parent
                                            seatPart = parent3 and v26.Health > 0 and v26.SeatPart
                                            flag18 = seatPart and v26.SeatPart ~= seat

                                            if flag18 then
                                                fn18("You can't sit on other vehicles while in Gucci!", "Invincibility")
                                            end

                                            if tbl16 == v27 then
                                                occupant = seat.Occupant
                                                playerFromCharacter = occupant and occupant ~= v26 and getPlayerFromCharacter(occupant.Parent)

                                                if playerFromCharacter then
                                                    fn18(playerFromCharacter.DisplayName .. " sat on your gucci!")
                                                end

                                                fn22()

                                                if playerFromCharacter then
                                                    fn23()
                                                end
                                            end

                                            fn21(v26)
                                            continue
                                        elseif exitTo == 24 then
                                            if tbl16 == v27 then
                                                fn23()
                                            end

                                            fn21(v26)
                                            continue
                                        elseif exitTo == 25 then
                                            if v23 ~= gucciType then
                                                local v29 = fn18
                                                local str5

                                                if object then
                                                    str5 = "Train doesn't have seats!"
                                                else
                                                    str5 = "Train doesn't exist!"
                                                end

                                                v29(str5)
                                                v23 = gucciType
                                            end

                                            continue
                                        elseif exitTo == 26 then
                                            flag21 = object and gucciType ~= "Train"

                                            if flag21 then
                                                tbl7.ToyAuraReserved[object] = nil
                                                tbl12.DestroyToy(object)
                                            end

                                            continue
                                        elseif exitTo == 27 then
                                            fn23()
                                            continue
                                        elseif exitTo == 28 then
                                            if tbl16 == v27 then
                                                fn22()
                                            end

                                            fn21(v26)
                                            continue
                                        elseif exitTo == 29 then
                                            flag19 = v26.Sit and seat.Occupant == v26
                                            flag20 = not flag19

                                            if tbl16 == v27 then
                                                fn23()
                                            end

                                            if flag20 then
                                                fn21(v26)
                                            end

                                            continue
                                        elseif exitTo == 30 then
                                            v26:SetStateEnabled(Enum.HumanoidStateType.Jumping, true)

                                            while fn25() do
                                                task.wait()
                                            end

                                            parent3 = v26.Parent
                                            seatPart = parent3 and v26.Health > 0 and v26.SeatPart
                                            flag18 = seatPart and v26.SeatPart ~= seat

                                            if flag18 then
                                                fn18("You can't sit on other vehicles while in Gucci!", "Invincibility")
                                            end

                                            if tbl16 == v27 then
                                                occupant = seat.Occupant
                                                playerFromCharacter = occupant and occupant ~= v26 and getPlayerFromCharacter(occupant.Parent)

                                                if playerFromCharacter then
                                                    fn18(playerFromCharacter.DisplayName .. " sat on your gucci!")
                                                end

                                                fn22()

                                                if playerFromCharacter then
                                                    fn23()
                                                end
                                            end

                                            fn21(v26)
                                            continue
                                        elseif exitTo == 31 then
                                            if tbl16 == v27 then
                                                fn23()
                                            end

                                            fn21(v26)
                                            continue
                                        elseif exitTo == 32 then
                                            fn23()
                                            continue
                                        elseif exitTo == 33 then
                                            if tbl16 == v27 then
                                                fn22()
                                            end

                                            fn21(v26)
                                            continue
                                        elseif exitTo == 34 then
                                            flag19 = v26.Sit and seat.Occupant == v26
                                            flag20 = not flag19

                                            if tbl16 == v27 then
                                                fn23()
                                            end

                                            if flag20 then
                                                fn21(v26)
                                            end

                                            continue
                                        elseif exitTo == 35 then
                                            v26:SetStateEnabled(Enum.HumanoidStateType.Jumping, true)

                                            while fn25() do
                                                task.wait()
                                            end

                                            parent3 = v26.Parent
                                            seatPart = parent3 and v26.Health > 0 and v26.SeatPart
                                            flag18 = seatPart and v26.SeatPart ~= seat

                                            if flag18 then
                                                fn18("You can't sit on other vehicles while in Gucci!", "Invincibility")
                                            end

                                            if tbl16 == v27 then
                                                occupant = seat.Occupant
                                                playerFromCharacter = occupant and occupant ~= v26 and getPlayerFromCharacter(occupant.Parent)

                                                if playerFromCharacter then
                                                    fn18(playerFromCharacter.DisplayName .. " sat on your gucci!")
                                                end

                                                fn22()

                                                if playerFromCharacter then
                                                    fn23()
                                                end
                                            end

                                            fn21(v26)
                                            continue
                                        elseif exitTo == 36 then
                                            if tbl16 == v27 then
                                                fn23()
                                            end

                                            fn21(v26)
                                            continue
                                        end
                                    end
                                end

                                break
                            end
                        end

                        tbl12.SetGucciAntiGrab = function(arg)
                            tbl8.GucciAntiGrab = arg and not flag11
                            if not tbl8.GucciAntiGrab then
                                fn23()
                                return
                            end

                            if flag12 then
                                return
                            end
                            flag12 = true

                            task.spawn(function()
                                local ok, result = pcall(fn24)
                                fn23()
                                flag12 = nil

                                if not ok then
                                    if not flag11 then
                                        toggles.GucciAntiGrab:SetValue(false)
                                    end
                                end
                            end)
                        end
                    end
                end

                do
                    local espConfig, tbl16, tbl17, obj, fn21, fn22

                    do
                        tbl12.IsWaitingPCLD = function(arg)
                            return arg and arg.Position == Vector3.zero
                        end

                        tbl12.ClearPCLDAssignment = function(arg, arg2)
                            if not arg2 then
                                return
                            end
                            local player = arg2 and arg2.Player

                            if player and tbl7.PCLD[player] == arg then
                                tbl7.PCLD[player] = nil
                            end

                            table.clear(arg2)
                            arg2.Hits = 0

                            if arg and arg.Parent then
                                arg:SetAttribute("CurrentlyAssignedTo", nil)
                            end

                            if tbl8.PCLDESP and tbl12.UpdatePCLDESP then
                                tbl12.UpdatePCLDESP(arg)
                            end
                        end

                        tbl12.UpdatePCLDAssignments = function()
                            local pcldTracker = tbl7.PCLDTracker
                            local players = pcldTracker.Players
                            local positions = pcldTracker.Positions
                            table.clear(players)
                            table.clear(positions)
                            local flag12 = false

                            for k in tbl7.PCLDParts, nil, nil do
                                local v23 = pcldTracker.PartStates[k]
                                local flag13 = k.Parent and k.Name == "PlayerCharacterLocationDetector" and not tbl12.IsWaitingPCLD(k)

                                if flag13 then
                                    flag13 = not v23 or not v23.Player or v23.Player.Parent ~= Players
                                end

                                if flag13 then
                                    flag12 = true
                                    break
                                end
                            end

                            if flag12 then
                                for _, v23 in ipairs(tbl7.PlayerList) do
                                    local v24, v25, v26 = tbl12.Char(v23)

                                    if v25 and v26 and v26.Health > 0 then
                                        players[#players + 1] = v23
                                        positions[#positions + 1] = v25.Position
                                    end
                                end
                            end

                            for k in tbl7.PCLDParts, nil, nil do
                                if not k.Parent or k.Name ~= "PlayerCharacterLocationDetector" then
                                    local v23 = pcldTracker.PartStates[k]

                                    if v23 then
                                        tbl12.ClearPCLDAssignment(k, v23)
                                    end

                                    pcldTracker.PartStates[k] = nil
                                    tbl7.PCLDParts[k] = nil
                                else
                                    local tbl18 = pcldTracker.PartStates[k]

                                    if not tbl18 then
                                        tbl18 = { Hits = 0 }
                                        pcldTracker.PartStates[k] = tbl18
                                    end

                                    if tbl12.IsWaitingPCLD(k) then
                                        if tbl18.Player or tbl18.Candidate or tbl18.Hits ~= 0 or k:GetAttribute("CurrentlyAssignedTo") ~= nil then
                                            tbl12.ClearPCLDAssignment(k, tbl18)
                                        end
                                    else
                                        if tbl8.PCLDESP and tbl12.CreatePCLDESP then
                                            tbl12.CreatePCLDESP(k)
                                        end

                                        local position, huge, huge2, v23, n36, v24, v25, v26, flag13, pcldesp, updatePCLDESP

                                        if tbl18.Player then
                                            if tbl18.Player.Parent == Players then
                                                tbl7.PCLD[tbl18.Player] = k

                                                if tbl8.PCLDESP and tbl12.UpdatePCLDESP then
                                                    tbl12.UpdatePCLDESP(k)
                                                end
                                            else
                                                tbl12.ClearPCLDAssignment(k, tbl18)
                                                position = k.Position
                                                huge = math.huge
                                                huge2 = math.huge
                                                v23 = nil

                                                for i, player in ipairs(players) do
                                                    n36 = position - positions[i]
                                                    v24 = n36:Dot(n36)

                                                    if v24 < huge then
                                                        huge2 = huge
                                                        v23 = player
                                                        huge = v24
                                                    elseif v24 < huge2 then
                                                        huge2 = v24
                                                    end
                                                end

                                                v25 = math.sqrt(huge)
                                                v26 = math.sqrt(huge2)
                                                flag13 = v23 and not tbl7.PCLD[v23] and v25 <= pcldTracker.MaxDistance and v26 - v25 >= pcldTracker.MinMargin

                                                if flag13 then
                                                    if tbl18.Candidate == v23 then
                                                        tbl18.Hits = tbl18.Hits + 1
                                                    else
                                                        tbl18.Candidate = v23
                                                        tbl18.Hits = 1
                                                    end

                                                    if tbl18.Hits >= pcldTracker.Confirmations then
                                                        tbl18.Player = v23
                                                        tbl18.Candidate = nil
                                                        tbl18.Hits = 0
                                                        tbl7.PCLD[v23] = k
                                                        k:SetAttribute("CurrentlyAssignedTo", v23.Name)
                                                        pcldesp = tbl8.PCLDESP
                                                        updatePCLDESP = pcldesp and tbl12.UpdatePCLDESP

                                                        if updatePCLDESP then
                                                            tbl12.UpdatePCLDESP(k)
                                                        end
                                                    end
                                                else
                                                    tbl18.Candidate = nil
                                                    tbl18.Hits = 0
                                                end
                                            end
                                        else
                                            position = k.Position
                                            huge = math.huge
                                            huge2 = math.huge
                                            v23 = nil

                                            for i, player in ipairs(players) do
                                                n36 = position - positions[i]
                                                v24 = n36:Dot(n36)

                                                if v24 < huge then
                                                    huge2 = huge
                                                    v23 = player
                                                    huge = v24
                                                elseif v24 < huge2 then
                                                    huge2 = v24
                                                end
                                            end

                                            v25 = math.sqrt(huge)
                                            v26 = math.sqrt(huge2)
                                            flag13 = v23 and not tbl7.PCLD[v23] and v25 <= pcldTracker.MaxDistance and v26 - v25 >= pcldTracker.MinMargin

                                            if flag13 then
                                                if tbl18.Candidate == v23 then
                                                    tbl18.Hits = tbl18.Hits + 1
                                                else
                                                    tbl18.Candidate = v23
                                                    tbl18.Hits = 1
                                                end

                                                if tbl18.Hits >= pcldTracker.Confirmations then
                                                    tbl18.Player = v23
                                                    tbl18.Candidate = nil
                                                    tbl18.Hits = 0
                                                    tbl7.PCLD[v23] = k
                                                    k:SetAttribute("CurrentlyAssignedTo", v23.Name)
                                                    pcldesp = tbl8.PCLDESP
                                                    updatePCLDESP = pcldesp and tbl12.UpdatePCLDESP

                                                    if updatePCLDESP then
                                                        tbl12.UpdatePCLDESP(k)
                                                    end
                                                end
                                            else
                                                tbl18.Candidate = nil
                                                tbl18.Hits = 0
                                            end
                                        end
                                    end
                                end
                            end
                        end

                        tbl12.DetectPCLD = function(arg)
                            return tbl7.PCLD[arg]
                        end

                        espConfig = tbl7.ESPConfig

                        do
                            local tbl18 = {}

                            tbl16 = {
                                Players = espConfig.Player.Objects,
                                PCLDs = espConfig.Server.Objects,
                                Stickies = espConfig.Sticky.Objects,
                                BlackHoles = espConfig.Blackhole.Objects,
                            }

                            tbl17 = {}
                            local obj2 = setmetatable({}, { __mode = "k" })
                            obj = setmetatable({}, { __mode = "k" })
                            local obj3 = setmetatable({}, { __mode = "k" })

                            local function fn23(arg)
                                if typeof(arg) == "Instance" then
                                    arg:Destroy()
                                end
                            end

                            fn21 = function(arg, arg2, arg3)
                                if arg[arg2] ~= arg3 then
                                    return
                                end
                                arg[arg2] = nil
                                local v23 = ipairs
                                local connections = arg3.Connections or {}

                                for _, connection in v23(connections) do
                                    connection:Disconnect()
                                end

                                local v24 = ipairs
                                local instances = arg3.Instances or {}

                                for _, instance in v24(instances) do
                                    fn23(instance)
                                end
                            end

                            tbl12.GetFont = function(arg)
                                local str5 = arg or "Arial"
                                if tbl18[str5] then
                                    return tbl18[str5]
                                end
                                local str6 = str5:gsub("|?Bold$", "")
                                local flag12 = str5:match("Bold$") ~= nil

                                local ok, result = pcall(function()
                                    return Enum.Font[str6]
                                end)

                                if not (ok and result) then
                                    result = Enum.Font.Arial
                                end

                                local bold

                                if flag12 then
                                    bold = Enum.FontWeight.Bold
                                else
                                    bold = Enum.FontWeight.Regular
                                end

                                local font = Font.new(Font.fromEnum(result).Family, bold)
                                tbl18[str5] = font
                                return font
                            end

                            tbl12.GetPlayerIcon = function(arg, arg2)
                                local ok, result = pcall(function()
                                    return Players:GetUserThumbnailAsync(arg.UserId, Enum.ThumbnailType.AvatarBust, Enum.ThumbnailSize["Size" .. (arg2 or "48x48")])
                                end)

                                local v23

                                if ok then
                                    v23 = result
                                else
                                    v23 = nil
                                end

                                return v23
                            end

                            fn22 = function(arg, arg2)
                                if obj3[arg2.Player] == arg2 then
                                    obj3[arg2.Player] = nil
                                end

                                fn21(tbl16.Players, arg, arg2)
                            end

                            tbl12.UpdatePlayerESP = function(arg)
                                local v23 = tbl16.Players[arg]
                                local player = espConfig.Player
                                if not v23 then
                                    return
                                end

                                if not (arg.Parent and v23.Player.Parent and v23.Head.Parent and v23.Highlight.Parent and v23.Billboard.Parent) then
                                    return fn22(arg, v23)
                                end
                                local playerESP = tbl8.PlayerESP
                                v23.Highlight.FillColor = player.FillColor
                                v23.Highlight.OutlineColor = Color3.new(1, 0, 0)
                                v23.Highlight.FillTransparency = 1
                                v23.Highlight.OutlineTransparency = player.OutlineTransparency
                                v23.Highlight.Enabled = playerESP and player.HighlightEnabled
                                v23.Billboard.StudsOffset = Vector3.new(0, player.NameYOffset, 0)
                                v23.Billboard.Enabled = playerESP and player.NameEnabled
                                v23.Icon.Size = UDim2.fromOffset(player.NameIconSize, player.NameIconSize)
                                v23.Icon.Visible = player.NameShowIcon and v23.Thumbnail ~= nil
                                v23.Label.TextSize = player.NameSize
                                v23.Label.TextColor3 = player.NameColor
                                v23.Label.TextTransparency = player.NameTransparency
                                v23.Label.TextStrokeColor3 = player.NameOutlineColor
                                v23.Label.TextStrokeTransparency = player.NameOutlineTransparency
                                v23.Label.FontFace = tbl12.GetFont(player.NameFont)
                            end

                            tbl12.RemovePlayerESP = function(arg)
                                local v23 = obj[arg]

                                if v23 then
                                    v23:Disconnect()
                                end

                                local v24 = obj2
                                obj[arg] = nil
                                v24[arg] = nil

                                for k, player in pairs(tbl16.Players) do
                                    if player.Player == arg then
                                        fn22(k, player)
                                    end
                                end
                            end

                            tbl12.CreatePlayerESP = function(arg)
                                local v23 = obj2[arg]
                                if v23 then
                                    task.spawn(v23, arg.Character)
                                    return
                                end
                                local v24 = nil

                                task.spawn(function()
                                    v24 = tbl12.GetPlayerIcon(arg)
                                    local v25 = obj3[arg]

                                    if v25 then
                                        v25.Thumbnail = v24

                                        if v24 and v25.Icon.Image ~= v24 then
                                            v25.Icon.Image = v24
                                        end

                                        tbl12.UpdatePlayerESP(v25.Character)
                                    end
                                end)

                                task.spawn(function()
                                    local lastUrl = nil
                                    while not flag11 and arg.Parent do
                                        task.wait(30)
                                        local entryRef = obj3[arg]
                                        if flag11 or not arg.Parent or not entryRef then
                                            continue
                                        end

                                        local okReq, body = pcall(game.HttpGet, game, string.format(
                                            "https://thumbnails.roblox.com/v1/users/avatar-headshot?userIds=%d&size=48x48&format=Png&isCircular=false",
                                            arg.UserId
                                        ))
                                        if okReq and type(body) == "string" then
                                            local okDec, decoded = pcall(function()
                                                return game:GetService("HttpService"):JSONDecode(body)
                                            end)
                                            local url = okDec and type(decoded) == "table" and decoded.data and decoded.data[1] and decoded.data[1].imageUrl

                                            if url and url ~= lastUrl then
                                                if lastUrl ~= nil and entryRef.Icon and entryRef.Icon.Parent then
                                                    local newIcon = tbl12.GetPlayerIcon(arg)
                                                    if newIcon then
                                                        entryRef.Thumbnail = newIcon
                                                        entryRef.Icon.Image = newIcon
                                                    end
                                                end
                                                lastUrl = url
                                            end
                                        end
                                    end
                                end)

                                local function fn24(character)
                                    if flag11 or not tbl8.PlayerESP or not character then
                                        return
                                    end

                                    if tbl16.Players[character] then
                                        return
                                    end
                                    local head = character:WaitForChild("Head", 5)
                                    if not head or flag11 or not tbl8.PlayerESP or not character.Parent then
                                        return
                                    end
                                    local clone = highlight:Clone()
                                    clone.Adornee = character
                                    clone.Parent = character
                                    local billboardGui = Instance.new("BillboardGui")
                                    billboardGui.Enabled = false
                                    billboardGui.Adornee = head
                                    billboardGui.Size = UDim2.fromOffset(200, 150)
                                    billboardGui.SizeOffset = Vector2.new(0, 0.5)
                                    billboardGui.AlwaysOnTop = true
                                    billboardGui.Parent = screenGui
                                    local uiListLayout = Instance.new("UIListLayout")
                                    uiListLayout.FillDirection = Enum.FillDirection.Vertical
                                    uiListLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
                                    uiListLayout.VerticalAlignment = Enum.VerticalAlignment.Bottom
                                    uiListLayout.Parent = billboardGui
                                    local imageLabel = Instance.new("ImageLabel")
                                    imageLabel.BackgroundTransparency = 1
                                    imageLabel.Size = UDim2.fromOffset(35, 35)
                                    imageLabel.ScaleType = Enum.ScaleType.Crop
                                    imageLabel.Image = v24 or ""
                                    imageLabel.Parent = billboardGui
                                    local textLabel = Instance.new("TextLabel")
                                    textLabel.BackgroundTransparency = 1
                                    textLabel.Size = UDim2.new(1, 0, 0, 0)
                                    textLabel.AutomaticSize = Enum.AutomaticSize.Y
                                    textLabel.TextStrokeTransparency = 0
                                    textLabel.TextXAlignment = Enum.TextXAlignment.Center
                                    textLabel.TextYAlignment = Enum.TextYAlignment.Top
                                    textLabel.Text = tbl12.FormatPlayer(arg, true)
                                    textLabel.Parent = billboardGui

                                    local tbl19 = {
                                        Character = character,
                                        Player = arg,
                                        Head = head,
                                        Highlight = clone,
                                        Billboard = billboardGui,
                                        Icon = imageLabel,
                                        Label = textLabel,
                                        Thumbnail = v24,
                                        Connections = {},
                                        Instances = { billboardGui, clone },
                                    }

                                    tbl16.Players[character] = tbl19
                                    obj3[arg] = tbl19

                                    tbl19.Connections[1] = character.AncestryChanged:Connect(function(child, parent2)
                                        if not parent2 then
                                            fn22(character, tbl19)
                                        end
                                    end)

                                    tbl12.UpdatePlayerESP(character)
                                end

                                obj2[arg] = fn24
                                obj[arg] = arg.CharacterAdded:Connect(fn24)
                                task.spawn(fn24, arg.Character)
                            end
                        end
                    end

                    local fn23, fn24

                    do
                        fn23 = function(arg, arg2)
                            tbl17[arg2] = nil
                            fn21(tbl16.PCLDs, arg, arg2)

                            if tbl12.SetSmoothPCLDConnection then
                                tbl12.SetSmoothPCLDConnection()
                            end
                        end

                        tbl12.UpdatePCLDESP = function(arg)
                            local v23 = tbl16.PCLDs[arg]
                            local server = espConfig.Server
                            if not v23 then
                                return
                            end

                            if not (arg.Parent and v23.Clone.Parent and v23.Box.Parent and v23.Billboard.Parent) then
                                return fn23(arg, v23)
                            end
                            local v24 = tbl12.IsWaitingPCLD(arg)
                            v23.Waiting = v24
                            v23.Box.Color3 = server.OutlineColor
                            v23.Box.SurfaceColor3 = server.FillColor
                            v23.Box.Transparency = server.OutlineTransparency
                            v23.Box.SurfaceTransparency = server.FillTransparency
                            v23.Box.LineThickness = server.OutlineThickness
                            v23.Box.Visible = tbl8.PCLDESP and not v24
                            local player = tbl7.PCLDTracker.PartStates[arg]
                            player = player and player.Player
                            local value = player and select(2, tbl12.Char(player))
                            value = value and value.Position - arg.Position
                            local flag12 = server.NameEnabled and tbl8.PCLDESP and not v24 and value and value:Dot(value) >= server.NameDistance * server.NameDistance
                            v23.Billboard.StudsOffset = Vector3.new(0, server.NameYOffset, 0)
                            v23.Billboard.Enabled = flag12 == true
                            if not flag12 then
                                return
                            end

                            if v23.CachedPlayer ~= player then
                                v23.CachedPlayer = player
                                v23.CachedName = tbl12.FormatPlayer(player, true, true)
                            end

                            v23.NameLabel.Text = v23.CachedName
                            v23.NameLabel.TextSize = server.NameSize
                            v23.NameLabel.TextColor3 = server.NameColor
                            v23.NameLabel.TextTransparency = server.NameTransparency
                            v23.NameLabel.TextStrokeColor3 = server.NameOutlineColor
                            v23.NameLabel.TextStrokeTransparency = server.NameOutlineTransparency
                            v23.NameLabel.FontFace = tbl12.GetFont(server.NameFont)
                        end

                        tbl12.CreatePCLDESP = function(arg)
                            if not arg or not arg.Parent or arg.Name ~= "PlayerCharacterLocationDetector" or tbl12.IsWaitingPCLD(arg) then
                                return
                            end
                            tbl7.PCLDParts[arg] = true
                            if tbl16.PCLDs[arg] then
                                return
                            end
                            local clone = arg:Clone()
                            clone:ClearAllChildren()
                            clone.Name = "SmoothPCLD"
                            clone.CFrame = arg.CFrame
                            clone.Anchored = true
                            clone.CanCollide = false
                            clone.CanTouch = false
                            clone.CanQuery = false
                            clone.CastShadow = false
                            clone.Transparency = 1
                            clone.Parent = arg.Parent
                            local clone2 = selectionBox:Clone()
                            clone2.Adornee = clone
                            clone2.Visible = not tbl12.IsWaitingPCLD(arg)
                            clone2.Parent = clone
                            local billboardGui = Instance.new("BillboardGui")
                            billboardGui.Enabled = false
                            billboardGui.Adornee = clone
                            billboardGui.Size = UDim2.fromOffset(200, 150)
                            billboardGui.SizeOffset = Vector2.new(0, 0.5)
                            billboardGui.AlwaysOnTop = true
                            billboardGui.Parent = screenGui
                            local textLabel = Instance.new("TextLabel")
                            textLabel.BackgroundTransparency = 1
                            textLabel.Size = UDim2.new(1, 0, 0, 0)
                            textLabel.AutomaticSize = Enum.AutomaticSize.Y
                            textLabel.Position = UDim2.fromScale(0, 1)
                            textLabel.AnchorPoint = Vector2.new(0, 1)
                            textLabel.TextStrokeTransparency = 0
                            textLabel.TextXAlignment = Enum.TextXAlignment.Center
                            textLabel.TextYAlignment = Enum.TextYAlignment.Top
                            textLabel.Parent = billboardGui
                            local now3 = tick()

                            local tbl18 = {
                                Part = arg,
                                Clone = clone,
                                Box = clone2,
                                Billboard = billboardGui,
                                NameLabel = textLabel,
                                From = clone.CFrame,
                                Target = arg.CFrame,
                                StartedAt = now3,
                                LastUpdate = now3,
                                Duration = 0.32,
                                Waiting = false,
                                Moving = false,
                                Connections = {},
                                Instances = { billboardGui, clone },
                            }

                            tbl16.PCLDs[arg] = tbl18

                            tbl18.Connections[1] = arg:GetPropertyChangedSignal("CFrame"):Connect(function()
                                if flag11 or not clone.Parent then
                                    return
                                end
                                local v23 = tbl12.IsWaitingPCLD(arg)
                                tbl18.Waiting = v23

                                if v23 then
                                    tbl18.Moving = false
                                    tbl17[tbl18] = nil
                                else
                                    if not tbl8.PCLDESP then
                                        tbl12.UpdatePCLDESP(arg)
                                        return
                                    end

                                    if not tbl8.SmoothPCLD then
                                        local cFrame2 = arg.CFrame
                                        tbl18.Moving = false
                                        tbl17[tbl18] = nil
                                        clone.CFrame = cFrame2
                                        tbl18.From = cFrame2
                                        tbl18.Target = cFrame2
                                        tbl18.LastUpdate = tick()
                                    elseif arg.CFrame ~= tbl18.Target then
                                        local now4 = tick()
                                        local n36 = now4 - tbl18.LastUpdate
                                        tbl18.From = clone.CFrame
                                        tbl18.Target = arg.CFrame
                                        tbl18.StartedAt = now4
                                        tbl18.LastUpdate = now4
                                        tbl18.Duration = math.clamp(n36 * 1.05, 0.08, 0.5)
                                        tbl18.Moving = true
                                        tbl17[tbl18] = true
                                        tbl12.SetSmoothPCLDConnection()
                                    end
                                end

                                tbl12.UpdatePCLDESP(arg)
                            end)

                            tbl18.Connections[2] = arg.AncestryChanged:Connect(function(child, parent2)
                                if not parent2 then
                                    fn23(arg, tbl18)
                                end
                            end)

                            tbl12.UpdatePCLDESP(arg)
                        end

                        tbl12.SnapPCLDESP = function()
                            for k, pclD in pairs(tbl16.PCLDs) do
                                if k.Parent and pclD.Clone.Parent then
                                    pclD.Moving = false

                                    if not tbl12.IsWaitingPCLD(k) then
                                        pclD.Clone.CFrame = k.CFrame
                                        pclD.From = k.CFrame
                                        pclD.Target = k.CFrame
                                        pclD.LastUpdate = tick()
                                    end

                                    tbl12.UpdatePCLDESP(k)
                                else
                                    fn23(k, pclD)
                                end
                            end

                            table.clear(tbl17)
                            tbl12.SetSmoothPCLDConnection()
                        end

                        fn24 = function(arg, arg2)
                            fn21(tbl16.Stickies, arg, arg2)
                        end

                        do
                            local function fn25(arg, adornee)
                                if not adornee:IsA("BasePart") or adornee.Transparency >= 1 or adornee.LocalTransparencyModifier >= 1 or arg.Parts[adornee] then
                                    return
                                end
                                local boxHandleAdornment = Instance.new("BoxHandleAdornment")
                                local tbl18 = {}
                                local n36 = adornee.Size * 0.5

                                local function fn26(arg2, arg3)
                                    local lineHandleAdornment = Instance.new("LineHandleAdornment")
                                    local v23 = adornee
                                    local cframe = CFrame.lookAt(arg2, arg3)
                                    local magnitude = (arg3 - arg2).Magnitude
                                    lineHandleAdornment.Adornee = v23
                                    lineHandleAdornment.CFrame = cframe
                                    lineHandleAdornment.Length = magnitude
                                    local v24 = screenGui
                                    lineHandleAdornment.Thickness = 2
                                    lineHandleAdornment.AlwaysOnTop = true
                                    lineHandleAdornment.ZIndex = 2
                                    lineHandleAdornment.Parent = v24
                                    table.insert(tbl18, lineHandleAdornment)
                                    table.insert(arg.Instances, lineHandleAdornment)
                                end

                                for i = -1, 1, 2 do
                                    for i2 = -1, 1, 2 do
                                        local vector = Vector3.new
                                        local x = n36.X
                                        local n37 = i * n36.Y
                                        local n38 = i2 * n36.Z
                                        fn26(Vector3.new(-n36.X, i * n36.Y, i2 * n36.Z), vector(x, n37, n38))
                                        local vector2 = Vector3.new
                                        local n39 = i * n36.X
                                        local y = n36.Y
                                        local n40 = i2 * n36.Z
                                        fn26(Vector3.new(i * n36.X, -n36.Y, i2 * n36.Z), vector2(n39, y, n40))
                                        local vector3 = Vector3.new
                                        local n41 = i * n36.X
                                        local n42 = i2 * n36.Y
                                        local z = n36.Z
                                        fn26(Vector3.new(i * n36.X, i2 * n36.Y, -n36.Z), vector3(n41, n42, z))
                                    end
                                end

                                local size = adornee.Size
                                boxHandleAdornment.Adornee = adornee
                                boxHandleAdornment.Size = size
                                boxHandleAdornment.AlwaysOnTop = true
                                boxHandleAdornment.ZIndex = 1
                                boxHandleAdornment.Parent = screenGui
                                arg.Parts[adornee] = { tbl18, boxHandleAdornment }
                                table.insert(arg.Instances, boxHandleAdornment)
                            end

                            tbl12.UpdateStickyESP = function(arg)
                                local v23 = tbl16.Stickies[arg]
                                local sticky = espConfig.Sticky
                                if not v23 then
                                    return
                                end

                                if not (arg.Parent and v23.StickyWeld.Parent) then
                                    return fn24(arg, v23)
                                end
                                local part1 = v23.StickyWeld.Part1
                                local character = localPlayer.Character
                                local flag12 = tbl8.StickyESP and part1 ~= nil

                                if flag12 then
                                    flag12 = not (character and part1:IsDescendantOf(character))
                                end

                                for k, part4 in pairs(v23.Parts) do
                                    if not k.Parent then
                                        v23.Parts[k] = nil
                                    else
                                        local visible = flag12 and k.Transparency < 1 and k.LocalTransparencyModifier < 1
                                        local v24 = part4[1]
                                        local v25 = part4[2]
                                        local visible2 = visible and sticky.OutlineTransparency < 1
                                        visible = visible and sticky.FillTransparency < 1

                                        for _, v26 in ipairs(v24) do
                                            if v26.Visible ~= visible2 then
                                                v26.Visible = visible2
                                            end

                                            if v26.Color3 ~= sticky.OutlineColor then
                                                v26.Color3 = sticky.OutlineColor
                                            end

                                            if v26.Transparency ~= sticky.OutlineTransparency then
                                                v26.Transparency = sticky.OutlineTransparency
                                            end

                                            if v26.Thickness ~= sticky.OutlineThickness then
                                                v26.Thickness = sticky.OutlineThickness
                                            end
                                        end

                                        if v25.Visible ~= visible then
                                            v25.Visible = visible
                                        end

                                        if v25.Color3 ~= sticky.FillColor then
                                            v25.Color3 = sticky.FillColor
                                        end

                                        if v25.Transparency ~= sticky.FillTransparency then
                                            v25.Transparency = sticky.FillTransparency
                                        end
                                    end
                                end
                            end

                            tbl12.CreateStickyESP = function(arg)
                                if tbl16.Stickies[arg] then
                                    return
                                end
                                local stickyPart = arg:WaitForChild("StickyPart", 0.15)
                                stickyPart = stickyPart and stickyPart:WaitForChild("StickyWeld", 0.15)
                                if not stickyPart or flag11 or not tbl8.StickyESP or not arg.Parent or tbl16.Stickies[arg] then
                                    return
                                end
                                local tbl18 = { StickyWeld = stickyPart, Parts = {}, Connections = {}, Instances = {} }
                                tbl16.Stickies[arg] = tbl18

                                for _, v23 in arg:QueryDescendants("BasePart") do
                                    fn25(tbl18, v23)
                                end

                                tbl18.Connections[1] = stickyPart:GetPropertyChangedSignal("Part1"):Connect(function()
                                    tbl12.UpdateStickyESP(arg)
                                end)

                                tbl18.Connections[2] = arg.AncestryChanged:Connect(function(child, parent2)
                                    if not parent2 then
                                        fn24(arg, tbl18)
                                    end
                                end)

                                tbl18.Connections[3] = stickyPart.Destroying:Connect(function()
                                    fn24(arg, tbl18)
                                end)

                                tbl18.Connections[4] = arg.DescendantAdded:Connect(function(descendant)
                                    fn25(tbl18, descendant)
                                    tbl12.UpdateStickyESP(arg)
                                end)

                                tbl12.UpdateStickyESP(arg)
                            end
                        end
                    end

                    do
                        local function fn25(arg, arg2)
                            fn21(tbl16.BlackHoles, arg, arg2)
                        end

                        tbl12.UpdateBlackHoleESP = function(arg)
                            local v23 = tbl16.BlackHoles[arg]
                            local blackhole = espConfig.Blackhole
                            if not v23 then
                                return
                            end

                            if not (arg.Parent and v23.Hole.Parent and v23.Highlight.Parent and v23.Billboard.Parent) then
                                return fn25(arg, v23)
                            end
                            v23.Highlight.FillColor = blackhole.FillColor
                            v23.Highlight.OutlineColor = blackhole.OutlineColor
                            v23.Highlight.FillTransparency = blackhole.FillTransparency
                            v23.Highlight.OutlineTransparency = blackhole.OutlineTransparency
                            v23.Highlight.Enabled = tbl8.BlackholeESP
                            v23.Billboard.StudsOffset = Vector3.new(0, blackhole.NameYOffset, 0)
                            v23.Billboard.Enabled = tbl8.BlackholeESP and blackhole.NameEnabled
                            v23.Label.TextSize = blackhole.NameSize
                            v23.Label.TextColor3 = blackhole.NameColor
                            v23.Label.TextTransparency = blackhole.NameTransparency
                            v23.Label.TextStrokeColor3 = blackhole.NameOutlineColor
                            v23.Label.TextStrokeTransparency = blackhole.NameOutlineTransparency
                            v23.Label.FontFace = tbl12.GetFont(blackhole.NameFont)
                        end

                        tbl12.CreateBlackHoleESP = function(arg, arg2)
                            if flag11 or not arg then
                                return
                            end

                            if tbl16.BlackHoles[arg] then
                                return tbl16.BlackHoles[arg]
                            end
                            local hole = arg:WaitForChild("Hole", 1.5)
                            if not hole then
                                return
                            end
                            local clone = highlight:Clone()
                            clone.Name = "Blackhole"
                            clone.Adornee = hole
                            clone.Parent = hole
                            local billboardGui = Instance.new("BillboardGui")
                            billboardGui.Name = "BlackholeName"
                            billboardGui.Enabled = false
                            billboardGui.Size = UDim2.fromOffset(220, 60)
                            billboardGui.SizeOffset = Vector2.new(0, 0.5)
                            billboardGui.StudsOffset = Vector3.new(0, 5, 0)
                            billboardGui.AlwaysOnTop = true
                            billboardGui.Adornee = hole
                            billboardGui.Parent = screenGui
                            local textLabel = Instance.new("TextLabel")
                            textLabel.Name = "Label"
                            textLabel.BackgroundTransparency = 1
                            textLabel.Size = UDim2.fromScale(1, 1)
                            textLabel.TextStrokeTransparency = 0
                            textLabel.TextXAlignment = Enum.TextXAlignment.Center
                            textLabel.TextYAlignment = Enum.TextYAlignment.Center
                            textLabel.Text = "Kicked: " .. tbl12.FormatPlayer(arg2, true)
                            textLabel.Parent = billboardGui

                            local tbl18 = {
                                Hole = hole,
                                Player = arg2,
                                Highlight = clone,
                                Billboard = billboardGui,
                                Label = textLabel,
                                Connections = {},
                                Instances = { billboardGui, clone },
                            }

                            tbl16.BlackHoles[arg] = tbl18

                            tbl18.Connections[1] = arg.AncestryChanged:Connect(function(child, parent2)
                                if not parent2 then
                                    fn25(arg, tbl18)
                                end
                            end)

                            tbl12.UpdateBlackHoleESP(arg)
                            return tbl18
                        end

                        tbl12.RefreshESP = function(arg)
                            task.spawn(function()
                                if arg == "Player" then
                                    for _, v23 in ipairs(tbl7.PlayerList) do
                                        if v23 ~= localPlayer then
                                            tbl12.CreatePlayerESP(v23)
                                        end
                                    end
                                elseif arg == "Server" then
                                    for k in pairs(tbl7.PCLDParts) do
                                        if not k.Parent or k.Name ~= "PlayerCharacterLocationDetector" then
                                            tbl7.PCLDParts[k] = nil
                                        elseif not tbl12.IsWaitingPCLD(k) then
                                            tbl12.CreatePCLDESP(k)
                                        end
                                    end
                                elseif arg == "Sticky" then
                                    for _, v23 in ipairs(workspace:QueryDescendants("BasePart#StickyPart")) do
                                        if v23.Parent then
                                            tbl12.CreateStickyESP(v23.Parent)
                                        end
                                    end
                                end

                                tbl12.UpdateESP(arg)
                            end)
                        end

                        tbl12.UpdateESP = function(arg)
                            local v23 = espConfig[arg]
                            if not v23 then
                                return
                            end

                            for k in pairs(v23.Objects) do
                                if arg == "Player" then
                                    tbl12.UpdatePlayerESP(k)
                                elseif arg == "Server" then
                                    tbl12.UpdatePCLDESP(k)
                                elseif arg == "Sticky" then
                                    tbl12.UpdateStickyESP(k)
                                elseif arg == "Blackhole" then
                                    tbl12.UpdateBlackHoleESP(k)
                                end
                            end
                        end

                        tbl12.UpdateSmoothPCLD = function()
                            local now3 = tick()

                            for k in pairs(tbl17) do
                                if k.Moving and k.Part.Parent and k.Clone.Parent then
                                    local n36 = math.clamp((now3 - k.StartedAt) / k.Duration, 0, 1)
                                    k.Clone.CFrame = k.From:Lerp(k.Target, n36)

                                    if n36 >= 1 then
                                        k.Moving = false
                                        tbl17[k] = nil
                                    end
                                else
                                    tbl17[k] = nil
                                end
                            end

                            if not next(tbl17) then
                                tbl12.SetSmoothPCLDConnection()
                            end
                        end

                        tbl12.SetSmoothPCLDConnection = function()
                            if not tbl8.PCLDESP or not tbl8.SmoothPCLD then
                                for k in pairs(tbl17) do
                                    k.Moving = false
                                end

                                table.clear(tbl17)
                            end

                            tbl12.SetRuntimeConnection("SmoothPCLD", RunService.RenderStepped, tbl8.PCLDESP and tbl8.SmoothPCLD and next(tbl17) ~= nil, tbl12.UpdateSmoothPCLD)
                        end

                        tbl12.CleanupESP = function()
                            table.clear(tbl17)
                            tbl12.SetSmoothPCLDConnection()

                            for k in pairs(obj) do
                                tbl12.RemovePlayerESP(k)
                            end

                            for k, player in pairs(tbl16.Players) do
                                fn22(k, player)
                            end

                            for k, pclD in pairs(tbl16.PCLDs) do
                                fn23(k, pclD)
                            end

                            for k, sticky in pairs(tbl16.Stickies) do
                                fn24(k, sticky)
                            end

                            for k, blackHole in pairs(tbl16.BlackHoles) do
                                fn25(k, blackHole)
                            end
                        end
                    end
                end
            end

            do
                tbl12.UpdateCustomCrosshair = function()
                    local customCrosshair = tbl7.CustomCrosshair
                    local flag12 = tbl8.CustomCrosshair and type(tbl9.CustomCrosshairImage) == "string" and tbl9.CustomCrosshairImage ~= ""

                    tbl12.SetRuntimeConnection("CustomCrosshairAdded", playerGui.ChildAdded, flag12, function(arg)
                        if arg:IsA("ScreenGui") and arg.Name == "Crosshairs" then
                            tbl12.UpdateCustomCrosshair()
                        end
                    end)

                    if not flag12 then
                        tbl12.SetRuntimeConnection("CustomCrosshairEnabled", playerGui.ChildAdded, false)
                        customCrosshair.GameScreen = nil

                        if customCrosshair.Gui then
                            customCrosshair.Gui:Destroy()
                            customCrosshair.Gui = nil
                            customCrosshair.Image = nil
                        end

                        for k, v23 in customCrosshair.Hidden, nil, nil do
                            if k.Parent then
                                k.Enabled = v23
                            end

                            customCrosshair.Hidden[k] = nil
                        end

                        return
                    end

                    if not (customCrosshair.Gui and customCrosshair.Gui.Parent) then
                        local screenGui2 = Instance.new("ScreenGui")
                        local imageLabel = Instance.new("ImageLabel")
                        screenGui2.Name = "RSCCustomCrosshair"
                        screenGui2.IgnoreGuiInset = true
                        screenGui2.ResetOnSpawn = false
                        screenGui2.DisplayOrder = 100
                        local udim2 = UDim2.fromScale(0.5, 0.5)
                        imageLabel.Name = "Crosshair"
                        imageLabel.AnchorPoint = Vector2.new(0.5, 0.5)
                        imageLabel.Position = udim2
                        local fit = Enum.ScaleType.Fit
                        imageLabel.BackgroundTransparency = 1
                        imageLabel.BorderSizePixel = 0
                        imageLabel.ScaleType = fit
                        imageLabel.Parent = screenGui2
                        screenGui2.Parent = playerGui
                        customCrosshair.Gui = screenGui2
                        customCrosshair.Image = imageLabel
                    end

                    customCrosshair.Image.Image = tbl9.CustomCrosshairImage
                    customCrosshair.Image.ImageColor3 = tbl9.CustomCrosshairColor
                    customCrosshair.Image.Size = UDim2.fromOffset(tbl9.CustomCrosshairSize, tbl9.CustomCrosshairSize)
                    local crosshairs = playerGui:FindFirstChild("Crosshairs")

                    if crosshairs and crosshairs:IsA("ScreenGui") then
                        if customCrosshair.Hidden[crosshairs] == nil then
                            customCrosshair.Hidden[crosshairs] = crosshairs.Enabled
                        end

                        crosshairs.Enabled = false

                        if customCrosshair.GameScreen ~= crosshairs then
                            tbl12.SetRuntimeConnection("CustomCrosshairEnabled", crosshairs:GetPropertyChangedSignal("Enabled"), false)
                            customCrosshair.GameScreen = crosshairs

                            tbl12.SetRuntimeConnection("CustomCrosshairEnabled", crosshairs:GetPropertyChangedSignal("Enabled"), true, function()
                                if tbl8.CustomCrosshair and crosshairs.Enabled then
                                    crosshairs.Enabled = false
                                end
                            end)
                        end
                    elseif customCrosshair.GameScreen then
                        tbl12.SetRuntimeConnection("CustomCrosshairEnabled", playerGui.ChildAdded, false)
                        customCrosshair.GameScreen = nil
                    end
                end

                tbl12.SetCustomCrosshair = function(customCrosshair)
                    tbl8.CustomCrosshair = customCrosshair
                    tbl12.UpdateCustomCrosshair()
                end

                local tbl16 = {}

                local function fn21(arg, arg2)
                    tbl7.CharacterHighlightParts[arg] = nil
                    arg2.MaterialConnection:Disconnect()
                    arg2.ColorConnection:Disconnect()

                    if arg.Parent then
                        local color = arg2.Color
                        local physical = arg2.Physical
                        arg.Material = arg2.Material
                        arg.Color = color
                        arg.CustomPhysicalProperties = physical
                    end
                end

                tbl12.ApplyCharacterHighlightPart = function(arg, affect)
                    if not (arg and arg:IsA("BasePart")) then
                        return
                    end
                    local tbl17 = tbl7.CharacterHighlightParts[arg]

                    if arg.Parent and not flag11 and tbl8.ForcefieldChar and tbl7.CharacterHighlightAffects[affect] then
                        if not tbl17 then
                            tbl17 = {
                                Material = arg.Material,
                                Color = arg.Color,
                                Affect = affect,
                                Physical = arg.CustomPhysicalProperties,
                                CurrentPhysical = arg.CurrentPhysicalProperties,
                            }

                            tbl7.CharacterHighlightParts[arg] = tbl17

                            tbl17.MaterialConnection = arg:GetPropertyChangedSignal("Material"):Connect(function()
                                if arg.Material ~= Enum.Material.ForceField and tbl7.CharacterHighlightParts[arg] == tbl17 and not flag11 and tbl8.ForcefieldChar and tbl7.CharacterHighlightAffects[tbl17.Affect] then
                                    arg.Material = Enum.Material.ForceField
                                end
                            end)

                            tbl17.ColorConnection = arg:GetPropertyChangedSignal("Color"):Connect(function()
                                if arg.Color ~= tbl9.ForcefieldColor and tbl7.CharacterHighlightParts[arg] == tbl17 and not flag11 and tbl8.ForcefieldChar and tbl7.CharacterHighlightAffects[tbl17.Affect] then
                                    arg.Color = tbl9.ForcefieldColor
                                end
                            end)
                        end

                        tbl17.Affect = affect

                        if affect == "Character" and arg.CustomPhysicalProperties ~= tbl17.CurrentPhysical then
                            arg.CustomPhysicalProperties = tbl17.CurrentPhysical
                        end

                        if arg.Material ~= Enum.Material.ForceField then
                            arg.Material = Enum.Material.ForceField
                        end

                        if arg.Color ~= tbl9.ForcefieldColor then
                            arg.Color = tbl9.ForcefieldColor
                        end
                    elseif tbl17 then
                        fn21(arg, tbl17)
                    end
                end

                tbl12.UpdateCharacterHighlightAffects = function()
                    for k, characterHighlightPart in pairs(tbl7.CharacterHighlightParts) do
                        if not k.Parent or flag11 or not tbl8.ForcefieldChar or not tbl7.CharacterHighlightAffects[characterHighlightPart.Affect] then
                            fn21(k, characterHighlightPart)
                        end
                    end

                    if not flag11 and tbl8.ForcefieldChar and tbl7.CharacterHighlightAffects["Coconut Forms"] then
                        for _, v23 in tbl7.CoconutForms.Models, nil, nil do
                            for _, v24 in v23:QueryDescendants("BasePart") do
                                tbl12.ApplyCharacterHighlightPart(v24, "Coconut Forms")
                            end
                        end
                    end

                    if not flag11 and tbl8.ForcefieldChar and tbl7.CharacterHighlightAffects["Anti Kick"] and v18 then
                        for _, v23 in v18:GetChildren() do
                            tbl12.ApplyCharacterHighlightPart(v23, "Anti Kick")
                        end
                    end

                    tbl12.UpdateChinaHat()
                end

                tbl12.ClearChinaHat = function()
                    if tbl16.Hat then
                        tbl16.Hat:Destroy()
                        tbl16.Hat = nil
                    end
                end

                tbl12.UpdateChinaHat = function()
                    local hat = tbl16.Hat
                    if not (hat and hat.Parent) then
                        return
                    end
                    local chinaHat = tbl8.ForcefieldChar and tbl7.CharacterHighlightAffects["China Hat"]
                    local forceField

                    if chinaHat then
                        forceField = Enum.Material.ForceField
                    else
                        forceField = Enum.Material.Neon
                    end

                    local forcefieldColor

                    if chinaHat then
                        forcefieldColor = tbl9.ForcefieldColor
                    else
                        forcefieldColor = tbl9.ChinaHatColor
                    end

                    local transparency

                    if chinaHat then
                        transparency = 0
                    else
                        transparency = 0.75
                    end

                    if hat.Material ~= forceField then
                        hat.Material = forceField
                    end

                    if hat.Color ~= forcefieldColor then
                        hat.Color = forcefieldColor
                    end

                    if hat.Transparency ~= transparency then
                        hat.Transparency = transparency
                    end
                end

                tbl12.CreateChinaHat = function(arg)
                    local head = arg and arg:WaitForChild("Head", 5)
                    if flag11 or not tbl8.ChinaHat or arg ~= localPlayer.Character or not head then
                        return
                    end
                    tbl12.ClearChinaHat()
                    local meshPart = Instance.new("MeshPart")
                    tbl16.Hat = meshPart
                    meshPart.Name = "RSCChinaHat"
                    meshPart.MeshId = "rbxassetid://1778999"
                    meshPart.Size = Vector3.new(3, 0.7, 3)
                    meshPart.Transparency = 0.75
                    meshPart.CanCollide = false
                    meshPart.CanTouch = false
                    meshPart.CanQuery = false
                    meshPart.Massless = true
                    meshPart.CastShadow = false
                    meshPart.DoubleSided = true
                    local v23 = currentCamera
                    meshPart.CFrame = head.CFrame * CFrame.new(0, 1, 0)
                    meshPart.Parent = v23
                    local weldConstraint = Instance.new("WeldConstraint", meshPart)
                    weldConstraint.Part0 = meshPart
                    weldConstraint.Part1 = head
                    tbl12.UpdateChinaHat()
                end

                tbl12.SetChinaHat = function(chinaHat)
                    tbl8.ChinaHat = chinaHat

                    tbl12.SetRuntimeConnection("ChinaHatRespawn", localPlayer.CharacterAdded, chinaHat, function(arg)
                        task.defer(tbl12.CreateChinaHat, arg)
                    end)

                    tbl12.SetRuntimeConnection("ChinaHatVisibility", RunService.RenderStepped, chinaHat, function()
                        if tbl16.Hat then
                            local hat = tbl16.Hat
                            local localTransparencyModifier

                            if (currentCamera.CFrame.Position - currentCamera.Focus.Position).Magnitude <= 0.6 then
                                localTransparencyModifier = 1
                            else
                                localTransparencyModifier = 0
                            end

                            hat.LocalTransparencyModifier = localTransparencyModifier
                        end
                    end)

                    if chinaHat then
                        task.defer(tbl12.CreateChinaHat, localPlayer.Character)
                    else
                        tbl12.ClearChinaHat()
                    end
                end

                local function fn22()
                    if tbl16.Connection then
                        tbl16.Connection:Disconnect()
                        tbl16.Connection = nil
                    end

                    tbl16.Character = nil

                    for k, characterHighlightPart in pairs(tbl7.CharacterHighlightParts) do
                        if characterHighlightPart.Affect == "Character" then
                            fn21(k, characterHighlightPart)
                        end
                    end
                end

                local function fn23(descendant)
                    if not tbl16.Character or not descendant:IsDescendantOf(tbl16.Character) then
                        return
                    end
                    tbl12.ApplyCharacterHighlightPart(descendant, "Character")
                end

                local function fn24(character)
                    fn22()
                    if flag11 or not tbl8.ForcefieldChar or not tbl7.CharacterHighlightAffects.Character or not character then
                        return
                    end
                    tbl16.Character = character
                    tbl16.Connection = character.DescendantAdded:Connect(fn23)

                    for _, v23 in ipairs(character:QueryDescendants("BasePart")) do
                        fn23(v23)
                    end
                end

                tbl12.UpdateCharacterHighlight = function()
                    if flag11 or not tbl8.ForcefieldChar then
                        return
                    end
                    local character = tbl16.Character
                    local forcefieldColor = tbl9.ForcefieldColor

                    for k, characterHighlightPart in pairs(tbl7.CharacterHighlightParts) do
                        if not k.Parent or not tbl7.CharacterHighlightAffects[characterHighlightPart.Affect] or characterHighlightPart.Affect == "Character" and (not character or not k:IsDescendantOf(character)) then
                            fn21(k, characterHighlightPart)
                        elseif k.Color ~= forcefieldColor then
                            k.Color = forcefieldColor
                        end
                    end

                    tbl12.UpdateChinaHat()
                end

                tbl12.SetCharacterHighlight = function(forcefieldChar)
                    tbl8.ForcefieldChar = forcefieldChar
                    local character = forcefieldChar and tbl7.CharacterHighlightAffects.Character

                    tbl12.SetRuntimeConnection("CharacterHighlightRespawn", localPlayer.CharacterAdded, character, function(arg)
                        task.defer(fn24, arg)
                    end)

                    tbl12.SetRuntimeConnection("CharacterHighlightAppearance", localPlayer.CharacterAppearanceLoaded, character, function(arg)
                        if arg ~= tbl16.Character then
                            return
                        end
                        tbl12.UpdateCharacterHighlight()
                    end)

                    if not character then
                        fn22()
                    elseif tbl16.Character ~= localPlayer.Character then
                        fn24(localPlayer.Character)
                    end

                    tbl12.UpdateCharacterHighlightAffects()
                end
            end

            tbl12.UpdateParticles = function(arg)
                local particleSettings = tbl7.ParticleSettings
                local flag12 = not arg

                if flag12 or arg == "BoxSize" then
                    part2.Size = Vector3.one * particleSettings.BoxSize
                end

                if flag12 or arg == "Texture" then
                    particleEmitter.Texture = particleSettings.Texture
                end

                if flag12 or arg == "Count" then
                    particleEmitter.Rate = particleSettings.Count
                end

                if flag12 or arg == "LifeTime" then
                    particleEmitter.Lifetime = NumberRange.new(particleSettings.LifeTime)
                end

                if flag12 or arg == "SpeedMin" or arg == "SpeedMax" then
                    particleEmitter.Speed = NumberRange.new(particleSettings.SpeedMin, particleSettings.SpeedMax)
                end

                if flag12 or arg == "Color" then
                    particleEmitter.Color = ColorSequence.new(particleSettings.Color)
                end

                if flag12 or arg == "ParticleSize" then
                    local v23 = particleEmitter
                    local numberSequence = NumberSequence.new
                    local tbl16 = {}
                    local v24 = NumberSequenceKeypoint.new(0, 0)
                    local v25 = NumberSequenceKeypoint.new(0.1, particleSettings.ParticleSize)
                    local v26 = NumberSequenceKeypoint.new(0.9, particleSettings.ParticleSize)
                    local new = NumberSequenceKeypoint.new
                    tbl16[1] = v24
                    tbl16[2] = v25
                    tbl16[3] = v26

                    do
                        local values = table.pack(new(1, 0))
                        table.move(values, 1, values.n, 4, tbl16)
                    end

                    v23.Size = numberSequence(tbl16)
                end

                if flag12 or arg == "Transparency" then
                    particleEmitter.Transparency = NumberSequence.new(particleSettings.Transparency)
                end
            end

            tbl12.UpdateParticlePosition = function()
                if currentCamera then
                    part2.CFrame = currentCamera.CFrame
                end
            end

            tbl12.SetParticlesEnabled = function(enabled)
                tbl7.ParticleSettings.Enabled = enabled
                local updateParticlePosition = tbl12.UpdateParticlePosition
                tbl12.SetRuntimeConnection("Particles", currentCamera:GetPropertyChangedSignal("CFrame"), enabled, updateParticlePosition)
                particleEmitter.Enabled = enabled

                if enabled then
                    tbl12.UpdateParticles()
                    tbl12.UpdateParticlePosition()
                else
                    particleEmitter:Clear()
                end
            end

            do
                local tbl16 = {}
                local flag12 = false
                local flag13 = false
                local flag14 = false
                local flag15 = false
                local tbl17 = { Materials = true, Textures = true, Reflections = true, Shadows = true }

                local function fn21(arg, arg2, arg3)
                    local v23 = arg[arg2]
                    if v23 == arg3 then
                        return
                    end

                    if not pcall(function()
                            arg[arg2] = arg3
                        end) then
                        return
                    end
                    tbl16[arg] = tbl16[arg] or {}
                    tbl16[arg][arg2] = tbl16[arg][arg2] or { v23, arg3 }
                end

                local function fn22(arg)
                    if not flag12 then
                        return
                    end

                    if arg:IsA("BasePart") and not arg:IsA("Terrain") then
                        if tbl17.Materials and arg.Material ~= Enum.Material.ForceField then
                            fn21(arg, "Material", Enum.Material.SmoothPlastic)
                            fn21(arg, "MaterialVariant", "")
                        end

                        if tbl17.Reflections then
                            fn21(arg, "Reflectance", 0)
                        end

                        if tbl17.Shadows then
                            fn21(arg, "CastShadow", false)
                        end

                        if tbl17.Textures and arg:IsA("MeshPart") then
                            fn21(arg, "TextureID", "")
                        end
                    elseif tbl17.Textures and (arg:IsA("Decal") or arg:IsA("Texture")) then
                        fn21(arg, "Transparency", 1)
                    elseif tbl17.Textures and arg:IsA("SpecialMesh") then
                        fn21(arg, "TextureId", "")
                    end
                end

                tbl12.SetBoostFPS = function(arg)
                    flag12 = arg and not flag11
                    local v23 = flag14
                    local flag16

                    if flag14 then
                        flag16 = v23
                    else
                        flag16 = flag12 == flag13 and not flag15
                    end

                    if flag16 then
                        return
                    end
                    flag14 = true

                    task.spawn(function()
                        while true do
                            local now3 = os.clock()

                            if flag12 and not flag13 then
                                flag13 = true
                                flag15 = false

                                if tbl17.Shadows then
                                    fn21(Lighting, "GlobalShadows", false)
                                end

                                tbl12.SetRuntimeConnection("BoostFPSAdded", workspace.DescendantAdded, true, fn22)

                                for _, v24 in workspace:QueryDescendants("BasePart, Decal, Texture, SpecialMesh") do
                                    if flag12 then
                                        fn22(v24)

                                        if os.clock() - now3 > 0.004 then
                                            task.wait()
                                            now3 = os.clock()
                                        end

                                        continue
                                    end

                                    break
                                end
                            else
                                tbl12.SetRuntimeConnection("BoostFPSAdded", nil, false)

                                for k, v24 in tbl16, nil, nil do
                                    if k.Parent then
                                        for k2, v25 in v24, nil, nil do
                                            if k[k2] == v25[2] then
                                                pcall(function()
                                                    k[k2] = v25[1]
                                                end)
                                            end
                                        end
                                    end

                                    if not flag11 and os.clock() - now3 > 0.004 then
                                        task.wait()
                                        now3 = os.clock()
                                    end
                                end

                                table.clear(tbl16)
                                flag13 = false

                                if not flag12 then
                                    flag15 = false
                                end
                            end

                            if not (flag12 == flag13 and not flag15) then
                                continue
                            end
                            break
                        end

                        flag14 = false
                    end)
                end

                tbl12.SetBoostFPSOptions = function(arg)
                    tbl17 = arg
                    flag15 = flag12
                    tbl12.SetBoostFPS(flag12)
                end
            end
        end

        do
            do
                local anchorSettings, objectStates, objectGroups, tbl16, n36, vector, vector2, fn21, fn22, fn23
                local fn24, fn25, fn26, fn27, fn28, fn29

                do
                    do
                        local fn30

                        do
                            local fn31

                            do
                                tbl12.SetCameraOcclusionMode = function(devCameraOcclusionMode)
                                    if pcall(function()
                                            localPlayer.DevCameraOcclusionMode = devCameraOcclusionMode
                                        end) and localPlayer.DevCameraOcclusionMode == devCameraOcclusionMode then
                                        return true
                                    end
                                    return sethiddenproperty and pcall(sethiddenproperty, localPlayer, "DevCameraOcclusionMode", devCameraOcclusionMode)
                                end

                                tbl12.SetCameraPopper = function(arg)
                                    local states = tbl7.States
                                    local cameraPopperPatch = states.CameraPopperPatch

                                    if not arg then
                                        if not cameraPopperPatch then
                                            return true
                                        end
                                        local ok = pcall(cameraPopperPatch[1], cameraPopperPatch[2], cameraPopperPatch[3])

                                        if ok then
                                            states.CameraPopperPatch = nil
                                        end

                                        return ok
                                    end

                                    if cameraPopperPatch then
                                        return true
                                    end
                                    local v22 = hookfunction or replaceclosure
                                    local playerModule = localPlayer.PlayerScripts:FindFirstChild("PlayerModule")
                                    playerModule = playerModule and playerModule:FindFirstChild("CameraModule")
                                    playerModule = playerModule and playerModule:FindFirstChild("ZoomController")
                                    playerModule = playerModule and playerModule:FindFirstChild("Popper")
                                    if not v22 or not playerModule then
                                        return false
                                    end
                                    local ok, result = pcall(require, playerModule)
                                    if not ok or type(result) ~= "function" then
                                        return false
                                    end

                                    local ok2, result2 = pcall(v22, result, function(arg2, arg3)
                                        return arg3
                                    end)

                                    if ok2 then
                                        states.CameraPopperPatch = { v22, result, result2 }
                                    end

                                    return ok2
                                end

                                tbl12.SetCameraNoclip = function(cameraNoclip)
                                    local states = tbl7.States
                                    tbl8.CameraNoclip = cameraNoclip
                                    local v22 = cameraNoclip and tbl12.SetCameraPopper(true)

                                    if cameraNoclip then
                                        if states.CameraOcclusionMode == nil then
                                            states.CameraOcclusionMode = localPlayer.DevCameraOcclusionMode
                                        end

                                        if not v22 then
                                            tbl12.SetCameraOcclusionMode(Enum.DevCameraOcclusionMode.Invisicam)
                                        end
                                    end

                                    tbl12.SetRuntimeConnection("CameraNoclip", localPlayer:GetPropertyChangedSignal("DevCameraOcclusionMode"), cameraNoclip and not v22, function()
                                        if tbl8.CameraNoclip and localPlayer.DevCameraOcclusionMode ~= Enum.DevCameraOcclusionMode.Invisicam then
                                            tbl12.SetCameraOcclusionMode(Enum.DevCameraOcclusionMode.Invisicam)
                                        end
                                    end)

                                    if not cameraNoclip then
                                        tbl12.SetCameraPopper(false)

                                        if states.CameraOcclusionMode ~= nil then
                                            tbl12.SetCameraOcclusionMode(states.CameraOcclusionMode)
                                            states.CameraOcclusionMode = nil
                                        end
                                    end
                                end

                                tbl12.UpdateAspectRatio = function()
                                    currentCamera.CFrame = currentCamera.CFrame * CFrame.new(0, 0, 0, 1, 0, 0, 0, tbl9.AspectRatio, 0, 0, 0, 1)
                                end

                                tbl12.SetAspectRatio = function(aspectRatio)
                                    tbl9.AspectRatio = aspectRatio

                                    if aspectRatio == 1 then
                                        if tbl7.States.AspectRatio then
                                            RunService:UnbindFromRenderStep("RSC-AR")
                                        end

                                        tbl7.States.AspectRatio = nil
                                    elseif not tbl7.States.AspectRatio then
                                        tbl7.States.AspectRatio = true
                                        RunService:BindToRenderStep("RSC-AR", Enum.RenderPriority.Camera.Value + 1, tbl12.UpdateAspectRatio)
                                    end
                                end

                                do
                                    local n37 = 2147483648
                                    local n38 = 1e9

                                    fn31 = function(arg)
                                        local function fn32(arg2)
                                            if not arg2 or not arg2:IsA("BasePart") then
                                                return false
                                            end
                                            local position = arg2.Position
                                            return math.abs(math.abs(position.X) - n37) > n38 and math.abs(math.abs(position.Z) - n37) > n38
                                        end

                                        return fn32(arg.Part0) and fn32(arg.Part1)
                                    end
                                end
